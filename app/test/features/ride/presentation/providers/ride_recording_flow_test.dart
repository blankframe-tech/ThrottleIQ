import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/services/app_modules.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/cloud/sync_manager.dart';
import 'package:throttleiq/core/constants/ride_prefs_keys.dart';
import 'package:throttleiq/core/database/database_helper.dart';
import 'package:throttleiq/core/realtime/realtime_providers.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/ride/presentation/providers/ride_recording_provider.dart';

class _User extends Fake implements User {
  @override
  String get uid => 'u1';
}

class _Sync extends Mock implements SyncManager {
  @override
  Future<void> sync() async {}
}

/// Location on, permission granted, fixes from a stream the test owns.
class _Geo extends GeolocatorPlatform {
  final fixes = StreamController<Position>.broadcast();

  @override
  Future<bool> isLocationServiceEnabled() async => true;

  @override
  Future<LocationPermission> checkPermission() async =>
      LocationPermission.whileInUse;

  @override
  Stream<Position> getPositionStream({LocationSettings? locationSettings}) =>
      fixes.stream;
}

/// #50 / §90.B9: the recorder's own start → pause → resume → stop flow,
/// against the real notifier with fakes for GPS, plugins and the cloud.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setupFirebaseCoreMocks();
  setUpAll(Firebase.initializeApp);
  sqfliteFfiInit();

  late Database db;
  late GeolocatorPlatform originalGeo;
  late _Geo geo;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    databaseFactory = databaseFactoryFfi;
    db = await databaseFactory.openDatabase(inMemoryDatabasePath);
    await DatabaseHelper.instance.createSchemaForTesting(db);
    DatabaseHelper.overrideDatabaseForTesting(db);
    await db.insert('bikes', {
      'id': 'b1',
      'user_id': 'u1',
      'brand': 'Bajaj',
      'model': 'Pulsar',
      'is_active': 1,
      'created_at': DateTime(2026, 10, 29).toIso8601String(),
    });
    originalGeo = GeolocatorPlatform.instance;
    geo = _Geo();
    GeolocatorPlatform.instance = geo;
    // Haptics, wakelock and the IMU have no host side under test.
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
        const MethodChannel('vibration'), (_) async => false);
    messenger.setMockMessageHandler(
        'dev.flutter.pigeon.wakelock_plus_platform_interface.WakelockPlusApi.toggle',
        (_) async => const StandardMessageCodec().encodeMessage(<Object?>[]));
    for (final name in [
      'dev.fluttercommunity.plus/sensors/user_accel',
      'dev.fluttercommunity.plus/sensors/gyroscope',
      'dev.fluttercommunity.plus/sensors/accelerometer',
      'dev.fluttercommunity.plus/sensors/method',
    ]) {
      messenger.setMockMethodCallHandler(
          MethodChannel(name), (_) async => null);
    }
  });

  tearDown(() async {
    GeolocatorPlatform.instance = originalGeo;
    await geo.fixes.close();
    DatabaseHelper.overrideDatabaseForTesting(null);
    await db.close();
  });

  /// Runs [body] with stray async errors from fire-and-forget side effects
  /// (analytics, stats, home widget: no backend here) ignored, while the
  /// body's own failures, expectations included, still fail the test.
  Future<void> quietly(Future<void> Function() body) {
    final done = Completer<void>();
    runZonedGuarded(() async {
      try {
        await body();
        done.complete();
      } catch (e, st) {
        done.completeError(e, st);
      }
    }, (_, __) {});
    return done.future;
  }

  Future<String?> rideStatus(String id) async =>
      (await db.query('rides', where: 'id = ?', whereArgs: [id]))
          .single['status'] as String?;

  test('start, pause, resume and stop move the ride through every state',
      () async {
    final c = ProviderContainer(overrides: [
      syncManagerProvider.overrideWithValue(_Sync()),
      currentUserProvider.overrideWithValue(_User()),
      realtimeServicesProvider
          .overrideWith((ref) => RealtimeServices.disabled()),
    ]);
    addTearDown(c.dispose);
    final n = c.read(rideRecordingProvider.notifier);
    RideRecordingState s() => c.read(rideRecordingProvider);

    await quietly(() async {
      await n.startRide(bikeId: 'b1');
      expect(s().status, RecordingStatus.active);
      expect(s().error, isNull);
      final id = s().ride!.id;
      expect(s().ride!.bikeId, 'b1');
      expect(await rideStatus(id), 'active');
      expect(geo.fixes.hasListener, isTrue, reason: 'GPS opened on start');

      await n.pauseRide();
      expect(s().status, RecordingStatus.paused);
      expect(s().transitionPending, isFalse);
      // Cancelled, not paused (§90.C1): nothing buffers fixes while paused.
      expect(geo.fixes.hasListener, isFalse);
      final frozen = s().elapsed;
      await Future<void>.delayed(const Duration(milliseconds: 1100));
      expect(s().elapsed, frozen, reason: 'the clock stops while paused');

      // A second pause, or a stray resume while active, is a no-op.
      await n.pauseRide();
      expect(s().status, RecordingStatus.paused);

      await n.resumeRide();
      expect(s().status, RecordingStatus.active);
      expect(s().ride!.id, id, reason: 'same ride after resume');
      expect(geo.fixes.hasListener, isTrue);
      await n.resumeRide();
      expect(s().status, RecordingStatus.active);

      final stopped = await n.stopRide();
      expect(stopped, id);
      expect(s().status, RecordingStatus.idle);
      expect(s().ride, isNull);
      expect(geo.fixes.hasListener, isFalse, reason: 'GPS closed on stop');
      expect(await rideStatus(id), 'completed');
    });
  });

  test('a forgotten ride is cut back to when the bike stopped', () async {
    final c = ProviderContainer(overrides: [
      syncManagerProvider.overrideWithValue(_Sync()),
      currentUserProvider.overrideWithValue(_User()),
      realtimeServicesProvider
          .overrideWith((ref) => RealtimeServices.disabled()),
    ]);
    addTearDown(c.dispose);
    final n = c.read(rideRecordingProvider.notifier);
    final t0 = DateTime.now().toUtc().subtract(const Duration(minutes: 40));
    Position fix(int s,
            {required double speed, double lat = 23.81, double alt = 10}) =>
        Position(
          latitude: lat,
          longitude: 90.41,
          timestamp: t0.add(Duration(seconds: s)),
          accuracy: 5,
          altitude: alt,
          altitudeAccuracy: 0,
          heading: 0,
          headingAccuracy: 0,
          speed: speed,
          speedAccuracy: 0,
        );

    await quietly(() async {
      await n.startRide(bikeId: 'b1');
      final id = c.read(rideRecordingProvider).ride!.id;
      // Ridden: 10 s north at 10 m/s.
      for (var s = 0; s < 10; s++) {
        geo.fixes.add(fix(s, speed: 10, lat: 23.81 + s * 0.00009));
      }
      // Off the bike: up a lift to the 12th floor, 30 min of it.
      for (var s = 60; s < 1800; s += 60) {
        geo.fixes.add(fix(s, speed: 0.5, lat: 23.8109, alt: 10 + s / 30));
      }
      await Future<void>.delayed(const Duration(milliseconds: 50));

      final cutoff = n.forgottenRideCutoff;
      expect(cutoff, t0.add(const Duration(seconds: 9)));
      expect(await n.stopRide(endAt: cutoff), id);

      final ride =
          (await db.query('rides', where: 'id = ?', whereArgs: [id])).single;
      expect(DateTime.parse(ride['end_time'] as String), cutoff);
      expect(ride['elevation_gain_m'] ?? 0, lessThan(5),
          reason: 'the lift is gone');
      final times = [
        for (final p in await db
            .query('ride_points', where: 'ride_id = ?', whereArgs: [id]))
          DateTime.parse(p['timestamp'] as String),
      ];
      expect(times, isNotEmpty);
      expect(times.every((t) => !t.isAfter(cutoff!)), isTrue);
    });
  });

  // Ten minutes ridden, 45 parked. The clock kept running while parked, and a
  // parked bike sends no fixes to show it.
  test('a restored ride cut back loses the parked time too', () async {
    final t0 = DateTime.now().toUtc().subtract(const Duration(minutes: 55));
    await db.insert('rides', {
      'id': 'r1',
      'user_id': 'u1',
      'bike_id': 'b1',
      'start_time': t0.toIso8601String(),
      'status': 'active',
      'created_at': t0.toIso8601String(),
    });
    for (var s = 0; s <= 600; s += 5) {
      await db.insert('ride_points', {
        'ride_id': 'r1',
        'timestamp': t0.add(Duration(seconds: s)).toIso8601String(),
        'lat': 23.81 + s * 0.00009,
        'lng': 90.41,
        'speed_ms': 10.0,
        'accuracy_m': 5.0,
      });
    }
    SharedPreferences.setMockInitialValues({
      RidePrefsKeys.activeRideId: 'r1',
      RidePrefsKeys.elapsedSeconds: 3300,
    });
    final c = ProviderContainer(overrides: [
      syncManagerProvider.overrideWithValue(_Sync()),
      currentUserProvider.overrideWithValue(_User()),
      realtimeServicesProvider
          .overrideWith((ref) => RealtimeServices.disabled()),
    ]);
    addTearDown(c.dispose);
    final n = c.read(rideRecordingProvider.notifier);
    await quietly(() async {
      await n.restoreInterruptedRide();
      final s = c.read(rideRecordingProvider);
      expect(s.status, RecordingStatus.paused);
      expect(s.elapsed.inSeconds, 3300);
      expect(await n.stopRide(endAt: n.forgottenRideCutoff), 'r1');
      final ride = (await db.query('rides')).single;
      expect(ride['duration_s'], 600);
    });
  });

  test('start without a bike stays idle with a reason', () async {
    await db.delete('bikes');
    final c = ProviderContainer(overrides: [
      syncManagerProvider.overrideWithValue(_Sync()),
      currentUserProvider.overrideWithValue(_User()),
      realtimeServicesProvider
          .overrideWith((ref) => RealtimeServices.disabled()),
    ]);
    addTearDown(c.dispose);
    await c.read(rideRecordingProvider.notifier).startRide();
    final s = c.read(rideRecordingProvider);
    expect(s.status, RecordingStatus.idle);
    expect(s.error, kNoBikeRecordingError);
    expect(geo.fixes.hasListener, isFalse);
  });

  test('pause, resume and stop do nothing while idle', () async {
    final c = ProviderContainer(overrides: [
      syncManagerProvider.overrideWithValue(_Sync()),
      currentUserProvider.overrideWithValue(_User()),
      realtimeServicesProvider
          .overrideWith((ref) => RealtimeServices.disabled()),
    ]);
    addTearDown(c.dispose);
    final n = c.read(rideRecordingProvider.notifier);
    await n.pauseRide();
    await n.resumeRide();
    expect(await n.stopRide(), isNull);
    expect(c.read(rideRecordingProvider).status, RecordingStatus.idle);
  });

  test('battery saver: toggles mid-ride, reopens GPS, resets on next start',
      () async {
    final c = ProviderContainer(overrides: [
      syncManagerProvider.overrideWithValue(_Sync()),
      currentUserProvider.overrideWithValue(_User()),
      realtimeServicesProvider
          .overrideWith((ref) => RealtimeServices.disabled()),
    ]);
    addTearDown(c.dispose);
    final n = c.read(rideRecordingProvider.notifier);

    await quietly(() async {
      await n.startRide(bikeId: 'b1');
      expect(c.read(batterySaverProvider), isFalse);

      await n.setBatterySaver(true);
      expect(c.read(batterySaverProvider), isTrue);
      expect(geo.fixes.hasListener, isTrue, reason: 'GPS reopened, not lost');

      // Paused: only the flag moves; no stream is opened behind the pause.
      await n.pauseRide();
      await n.setBatterySaver(false);
      expect(c.read(batterySaverProvider), isFalse);
      expect(geo.fixes.hasListener, isFalse);

      await n.setBatterySaver(true);
      await n.resumeRide();
      expect(geo.fixes.hasListener, isTrue);
      await n.stopRide();

      await n.startRide(bikeId: 'b1');
      expect(c.read(batterySaverProvider), isFalse,
          reason: 'a new ride does not inherit the last toggle');
      await n.stopRide();
    });
  });

  test('Simple mode rides on battery saver; its toggle is hidden there',
      () async {
    final c = ProviderContainer(overrides: [
      syncManagerProvider.overrideWithValue(_Sync()),
      currentUserProvider.overrideWithValue(_User()),
      realtimeServicesProvider
          .overrideWith((ref) => RealtimeServices.disabled()),
      appModulesProvider
          .overrideWith((ref) => _Modules(const AppModules(simple: true))),
    ]);
    addTearDown(c.dispose);
    // The default a ride restored after a kill starts from.
    expect(c.read(batterySaverProvider), isTrue);
    final n = c.read(rideRecordingProvider.notifier);

    await quietly(() async {
      await n.startRide(bikeId: 'b1');
      expect(c.read(batterySaverProvider), isTrue,
          reason: 'on at any battery level in Simple');
      await n.stopRide();
    });
  });
}

class _Modules extends StateNotifier<AppModules> implements AppModulesNotifier {
  _Modules(super.state);
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
