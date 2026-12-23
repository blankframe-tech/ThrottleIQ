import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/cloud/cloud_repository.dart';
import 'package:throttleiq/core/cloud/firebase_providers.dart';
import 'package:throttleiq/core/database/database_helper.dart';
import 'package:throttleiq/core/services/app_update_gate.dart';
import 'package:throttleiq/core/services/weather_service.dart';
import 'package:throttleiq/features/ride/presentation/providers/helpers/ride_persistence_coordinator.dart';

class _NoWeather extends WeatherService {
  @override
  Future<RideWeather?> fetchForRide({
    required double lat,
    required double lng,
    required DateTime at,
  }) async =>
      null;
}

/// `config/app.roadSpeedSamples`: the anonymous road speed pool is neither
/// written nor read unless the server's copy says `true`.
void main() {
  sqfliteFfiInit();

  late FakeFirebaseFirestore fs;
  late Database db;

  setUp(() async {
    fs = FakeFirebaseFirestore();
    databaseFactory = databaseFactoryFfi;
    db = await databaseFactory.openDatabase(inMemoryDatabasePath);
    await DatabaseHelper.instance.createSchemaForTesting(db);
    DatabaseHelper.overrideDatabaseForTesting(db);
    for (var i = 0; i < 2; i++) {
      await db.insert('ride_points', {
        'ride_id': 'r1',
        'timestamp': '2026-12-01T08:00:0$i.000Z',
        'lat': 23.81,
        'lng': 90.41,
        'speed_ms': 10.0,
      });
    }
  });

  tearDown(() async {
    roadSpeedSamplesEnabled = false;
    DatabaseHelper.overrideDatabaseForTesting(null);
    await db.close();
  });

  Future<int> published() async =>
      (await fs.collectionGroup('samples').get()).docs.length;

  Future<void> publish() =>
      RidePersistenceCoordinator(firestore: fs, weatherService: _NoWeather())
          .publishSegmentBaselines('r1', DateTime(2026, 12, 1, 8));

  test('only a server copy saying true switches it on', () {
    const on = {'roadSpeedSamples': true};
    expect(roadSpeedSamplesOn(on, fromCache: false), isTrue);
    expect(roadSpeedSamplesOn(on, fromCache: true), isFalse);
    expect(roadSpeedSamplesOn(null, fromCache: false), isFalse);
    expect(roadSpeedSamplesOn({'minBuild': 1}, fromCache: false), isFalse);
    expect(roadSpeedSamplesOn({'roadSpeedSamples': 'true'}, fromCache: false),
        isFalse);
  });

  test('off: a finished ride publishes nothing and the pool is not read',
      () async {
    await publish();
    expect(await published(), 0);

    await fs
        .collection('roadSpeedSamples/seg/samples')
        .add({'speedKmh': 40, 'day': 1});
    final repo = CloudRepository.withFirestore(fs);
    expect(await repo.fetchRoadSpeedSamples('seg'), isEmpty);

    // Nothing was remembered while off: switching on reads the pool.
    roadSpeedSamplesEnabled = true;
    expect(await repo.fetchRoadSpeedSamples('seg'), [40.0]);
  });

  test('on: a finished ride publishes its segments', () async {
    roadSpeedSamplesEnabled = true;
    await publish();
    expect(await published(), 1);
  });

  test('the update gate\'s config/app listener flips the switch', () async {
    PackageInfo.setMockInitialValues(
      appName: 'ThrottleIQ',
      packageName: 'com.bft.throttleiq',
      version: '1.0.0',
      buildNumber: '26',
      buildSignature: '',
    );
    await fs.doc('config/app').set({'roadSpeedSamples': true});
    final container =
        ProviderContainer(overrides: [firestoreProvider.overrideWithValue(fs)]);
    addTearDown(container.dispose);
    container.listen(updateRequiredProvider, (_, __) {});

    await pumpEventQueue();
    expect(roadSpeedSamplesEnabled, isTrue);

    await fs.doc('config/app').set({'roadSpeedSamples': false});
    await pumpEventQueue();
    expect(roadSpeedSamplesEnabled, isFalse);
  });
}
