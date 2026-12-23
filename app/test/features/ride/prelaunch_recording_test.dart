import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/cloud/outbox_service.dart';
import 'package:throttleiq/core/database/daos/auto_detection_dao.dart';
import 'package:throttleiq/core/database/database_helper.dart';
import 'package:throttleiq/core/services/auto_tracking_service.dart';
import 'package:throttleiq/features/ride/presentation/providers/auto_tracking_provider.dart';
import 'package:throttleiq/features/ride/presentation/providers/helpers/live_session_coordinator.dart';
import 'package:throttleiq/features/ride/presentation/providers/ride_recording_provider.dart';

class _Geo extends GeolocatorPlatform {
  _Geo(
      {this.accuracy = LocationAccuracyStatus.precise, this.servicesOn = true});
  LocationAccuracyStatus accuracy;
  final bool servicesOn;

  @override
  Future<LocationAccuracyStatus> getLocationAccuracy() async => accuracy;

  @override
  Future<bool> isLocationServiceEnabled() async => servicesOn;
}

class _NoFirestore implements FirebaseFirestore {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Outbox implements OutboxService {
  final tokens = <String?>[];

  @override
  Future<bool> enqueueLiveSessionTeardown({
    required String uid,
    required String? token,
    String? linkKey,
    double? lastLat,
    double? lastLng,
    bool attemptNow = true,
  }) async {
    tokens.add(token);
    return false;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late GeolocatorPlatform original;
  setUp(() {
    original = GeolocatorPlatform.instance;
    SharedPreferences.setMockInitialValues({});
  });
  tearDown(() => GeolocatorPlatform.instance = original);

  test('a slow ride is not shown as stopped between fixes', () {
    // Slowest speed still on screen, km/h, for each distance filter in use.
    for (final filter in [3, 10, 25]) {
      expect(filter / staleSpeedSeconds(filter) * 3.6, lessThanOrEqualTo(6));
    }
    expect(staleSpeedSeconds(25), 15);
  });

  test('no recording mode asks for less than high accuracy', () {
    for (final saver in [true, false]) {
      for (final user in [true, false]) {
        final p = rideLocationProfile(saver: saver, userInitiated: user);
        expect(p.accuracy.index,
            greaterThanOrEqualTo(LocationAccuracy.high.index));
      }
    }
  });

  group('ensurePreciseLocation', () {
    test('an approximate grant that is not upgraded is refused', () async {
      GeolocatorPlatform.instance =
          _Geo(accuracy: LocationAccuracyStatus.reduced);
      var asked = 0;
      expect(await ensurePreciseLocation(requestUpgrade: () async => asked++),
          isFalse);
      expect(asked, 1);
    });

    test('an upgrade granted when asked lets the ride start', () async {
      final geo = _Geo(accuracy: LocationAccuracyStatus.reduced);
      GeolocatorPlatform.instance = geo;
      expect(
          await ensurePreciseLocation(
              requestUpgrade: () async =>
                  geo.accuracy = LocationAccuracyStatus.precise),
          isTrue);
    });
  });

  test('Location switched off keeps the auto-tracking choice', () async {
    SharedPreferences.setMockInitialValues({'auto_tracking_enabled': true});
    GeolocatorPlatform.instance = _Geo(servicesOn: false);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    expect(await container.read(autoTrackingEnabledProvider.future), isFalse);
    expect(await AutoTrackingService.isEnabled(), isTrue);
  });

  test('a restored app can still close the link shared before the kill',
      () async {
    SharedPreferences.setMockInitialValues({'live_session_token': 'alice|T1'});
    final outbox = _Outbox();
    LiveSessionCoordinator coordinator() => LiveSessionCoordinator(
        firestore: _NoFirestore(), publicLinkKey: () async => null);

    await coordinator().tearDownLiveShare(uid: 'bob', outbox: outbox);
    SharedPreferences.setMockInitialValues({'live_session_token': 'alice|T1'});
    await coordinator().tearDownLiveShare(uid: 'alice', outbox: outbox);
    await coordinator().tearDownLiveShare(uid: 'alice', outbox: outbox);

    expect(outbox.tokens, [null, 'T1', null]);
  });

  test('a detection left by a killed service does not swallow the next trip',
      () async {
    sqfliteFfiInit();
    final db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    await DatabaseHelper.instance.createSchemaForTesting(db);
    DatabaseHelper.overrideDatabaseForTesting(db);
    addTearDown(() async {
      DatabaseHelper.overrideDatabaseForTesting(null);
      await db.close();
    });
    final dao = AutoDetectionDao();
    await dao.insertDetection(
        id: 'yesterday',
        startedAt: DateTime.now().subtract(const Duration(hours: 12)),
        triggerSource: 'activity',
        userId: 'u1');

    expect(await AutoTrackingService.beginDetection(dao, 'activity'), isTrue);
    final fresh = (await dao.currentRecording())!['id'];
    expect(fresh, isNot('yesterday'));
    expect((await dao.recordingDetectionsWithLastActivity()).length, 1);

    // A live one is kept.
    expect(await AutoTrackingService.beginDetection(dao, 'activity'), isTrue);
    expect((await dao.currentRecording())!['id'], fresh);
  });
}
