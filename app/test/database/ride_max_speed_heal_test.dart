import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/database/daos/ride_point_dao.dart';
import 'package:throttleiq/core/database/database_helper.dart';
import 'package:throttleiq/features/ride/data/repositories/ride_max_speed_heal.dart';

/// Real in-memory SQLite tests for [RideMaxSpeedHeal] (#259).
void main() {
  sqfliteFfiInit();

  late Database db;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    databaseFactory = databaseFactoryFfi;
    db = await databaseFactory.openDatabase(inMemoryDatabasePath);
    await DatabaseHelper.instance.createSchemaForTesting(db);
    DatabaseHelper.overrideDatabaseForTesting(db);
    RideMaxSpeedHeal.resetForTesting();
  });

  tearDown(() async {
    DatabaseHelper.overrideDatabaseForTesting(null);
    RideMaxSpeedHeal.resetForTesting();
    await db.close();
  });

  Future<void> insertRide(
    String id, {
    required double maxSpeedMs,
    double avgSpeedMs = 5.7,
    String status = 'completed',
    int synced = 1,
    String updatedAt = '2026-12-14T04:00:00.000Z',
  }) {
    return db.insert('rides', {
      'id': id,
      'user_id': 'u1',
      'bike_id': 'b1',
      'start_time': '2026-12-14T03:09:17.000Z',
      'status': status,
      'max_speed_ms': maxSpeedMs,
      'avg_speed_ms': avgSpeedMs,
      'synced': synced,
      'created_at': '2026-12-14T03:09:17.000Z',
      'updated_at': updatedAt,
    });
  }

  Future<void> insertPoints(
    String rideId,
    List<({DateTime time, double speedMs, double? accuracyM, int segmentStart})>
        pts,
  ) async {
    final batch = db.batch();
    for (var i = 0; i < pts.length; i++) {
      final p = pts[i];
      batch.insert('ride_points', {
        'ride_id': rideId,
        'timestamp': p.time.toUtc().toIso8601String(),
        'lat': 23.7224 + i * 0.0001,
        'lng': 90.3865,
        'speed_ms': p.speedMs,
        'accuracy_m': p.accuracyM,
        'segment_start': p.segmentStart,
      });
    }
    await batch.commit(noResult: true);
  }

  Future<Map<String, Object?>> rideRow(String id) async =>
      (await db.query('rides', where: 'id = ?', whereArgs: [id])).single;

  test(
    'heals ride 3cf8c9b3 spike (65.9 -> 11.24 m/s), marks synced=0, bumps updated_at',
    () async {
      const oldStamp = '2026-12-14T04:00:00.000Z';
      await insertRide(
        '3cf8',
        maxSpeedMs: 65.939235,
        avgSpeedMs: 5.709,
        updatedAt: oldStamp,
      );
      await insertPoints('3cf8', [
        (
          time: DateTime.parse('2026-12-14T03:10:24.323Z'),
          speedMs: 0.0,
          accuracyM: 5.091,
          segmentStart: 0,
        ),
        (
          time: DateTime.parse('2026-12-14T03:10:27.706Z'),
          speedMs: 25.65,
          accuracyM: 9.657,
          segmentStart: 0,
        ),
        (
          time: DateTime.parse('2026-12-14T03:10:30.758Z'),
          speedMs: 26.66,
          accuracyM: 12.449,
          segmentStart: 0,
        ),
        (
          time: DateTime.parse('2026-12-14T03:10:32.702Z'),
          speedMs: 25.36,
          accuracyM: 12.317,
          segmentStart: 0,
        ),
        (
          time: DateTime.parse('2026-12-14T03:10:40.714Z'),
          speedMs: 3.19,
          accuracyM: 5.501,
          segmentStart: 0,
        ),
        (
          time: DateTime.parse('2026-12-14T03:14:12.616Z'),
          speedMs: 11.24,
          accuracyM: 3.533,
          segmentStart: 0,
        ),
      ]);

      final n = await RideMaxSpeedHeal(pause: Duration.zero).run();
      expect(n, 1);

      final row = await rideRow('3cf8');
      expect(row['max_speed_ms'] as double, closeTo(11.24, 1e-6));
      expect(row['synced'], 0);
      expect(row['updated_at'], isNot(oldStamp));

      final prefs = await SharedPreferences.getInstance();
      expect(
        prefs.getInt(RideMaxSpeedHeal.prefsVersionKey),
        RideMaxSpeedHeal.currentVersion,
      );

      // Second run is a no-op via version gate, and also idempotent if reset.
      expect(await RideMaxSpeedHeal(pause: Duration.zero).run(), 0);
      await db.update(
        'rides',
        {'synced': 1},
        where: 'id = ?',
        whereArgs: ['3cf8'],
      );
      await prefs.remove(RideMaxSpeedHeal.prefsVersionKey);
      expect(await RideMaxSpeedHeal(pause: Duration.zero).run(), 0);
      expect((await rideRow('3cf8'))['synced'], 1);
    },
  );

  test(
    'leaves a valid ride whose max sits inside a thinned 5s gap untouched',
    () async {
      final t0 = DateTime.utc(2026, 12, 14, 9);
      await insertRide('thinned', maxSpeedMs: 24.0, avgSpeedMs: 12.0);
      await insertPoints('thinned', [
        (time: t0, speedMs: 12.0, accuracyM: 4.0, segmentStart: 0),
        (
          time: t0.add(const Duration(seconds: 5)),
          speedMs: 12.0,
          accuracyM: 4.0,
          segmentStart: 0,
        ),
      ]);

      expect(await RideMaxSpeedHeal(pause: Duration.zero).run(), 0);
      final row = await rideRow('thinned');
      expect(row['max_speed_ms'], 24.0);
      expect(row['synced'], 1);
    },
  );

  test(
    'skips rides without points, zero-speed points, or unfinished status',
    () async {
      final t0 = DateTime.utc(2026, 12, 14, 9);
      await insertRide('no-pts', maxSpeedMs: 65.0);
      await insertRide('zero-pts', maxSpeedMs: 65.0);
      await insertPoints('zero-pts', [
        (time: t0, speedMs: 0.0, accuracyM: 5.0, segmentStart: 0),
        (
          time: t0.add(const Duration(seconds: 5)),
          speedMs: 0.0,
          accuracyM: 5.0,
          segmentStart: 0,
        ),
      ]);
      await insertRide('active', maxSpeedMs: 65.0, status: 'active');
      await insertPoints('active', [
        (time: t0, speedMs: 10.0, accuracyM: 4.0, segmentStart: 0),
      ]);

      expect(await RideMaxSpeedHeal(pause: Duration.zero).run(), 0);
      for (final id in ['no-pts', 'zero-pts', 'active']) {
        final r = await rideRow(id);
        expect(r['max_speed_ms'], 65.0, reason: id);
        expect(r['synced'], 1, reason: id);
      }
    },
  );

  test('never heals below avg_speed_ms or raises max_speed_ms', () async {
    final t0 = DateTime.utc(2026, 12, 14, 9);
    await insertRide('floor', maxSpeedMs: 65.0, avgSpeedMs: 15.0);
    await insertPoints('floor', [
      (time: t0, speedMs: 10.0, accuracyM: 4.0, segmentStart: 0),
      (
        time: t0.add(const Duration(seconds: 1)),
        speedMs: 10.0,
        accuracyM: 4.0,
        segmentStart: 0,
      ),
    ]);

    await insertRide('never-raise', maxSpeedMs: 12.0, avgSpeedMs: 15.0);
    await insertPoints('never-raise', [
      (time: t0, speedMs: 10.0, accuracyM: 4.0, segmentStart: 0),
    ]);

    expect(await RideMaxSpeedHeal(pause: Duration.zero).run(), 1);
    expect((await rideRow('floor'))['max_speed_ms'], 15.0);
    expect((await rideRow('never-raise'))['max_speed_ms'], 12.0);
    expect((await rideRow('never-raise'))['synced'], 1);
  });

  test('segment_start pause gap does not widen physicalMaxSpeedCeiling', () {
    final t0 = DateTime.utc(2026, 12, 14, 9);
    final ceiling = RideMaxSpeedHeal.physicalMaxSpeedCeiling(
      [
        (time: t0, lat: 23.8, lng: 90.4, speedMs: 5.0, accuracyM: 4.0),
        (
          time: t0.add(const Duration(minutes: 20)),
          lat: 23.8,
          lng: 90.4,
          speedMs: 5.0,
          accuracyM: 4.0,
        ),
      ],
      segmentStartIndices: {1},
    );
    expect(ceiling, 5.0);
  });

  test(
    'does not clobber a ride edited concurrently between read and write',
    () async {
      final t0 = DateTime.utc(2026, 12, 14, 9);
      await insertRide('race', maxSpeedMs: 65.0, avgSpeedMs: 5.0);
      await insertPoints('race', [
        (time: t0, speedMs: 10.0, accuracyM: 4.0, segmentStart: 0),
        (
          time: t0.add(const Duration(seconds: 1)),
          speedMs: 10.0,
          accuracyM: 4.0,
          segmentStart: 0,
        ),
      ]);

      final n = await RideMaxSpeedHeal(
        pointDao: _MutatingPointDao(db),
        pause: Duration.zero,
      ).run();
      expect(n, 0);
      expect((await rideRow('race'))['max_speed_ms'], 18.0);
    },
  );

  test(
      'heals crash rides across batches and re-runs when prefs version is older',
      () async {
    final t0 = DateTime.utc(2026, 12, 14, 9);
    for (final id in ['c1', 'c2', 'c3']) {
      await insertRide(
        id,
        maxSpeedMs: 65.0,
        avgSpeedMs: 5.0,
        status: 'crash',
      );
      await insertPoints(id, [
        (time: t0, speedMs: 10.0, accuracyM: 4.0, segmentStart: 0),
      ]);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(RideMaxSpeedHeal.prefsVersionKey, 0);

    final n = await RideMaxSpeedHeal(batchSize: 2, pause: Duration.zero).run();
    expect(n, 3);
    for (final id in ['c1', 'c2', 'c3']) {
      expect((await rideRow(id))['max_speed_ms'], 10.0, reason: id);
      expect((await rideRow(id))['synced'], 0, reason: id);
    }
  });

  test('runOncePerStart runs at most once per process and catches errors',
      () async {
    final t0 = DateTime.utc(2026, 12, 14, 9);
    await insertRide('once', maxSpeedMs: 65.0, avgSpeedMs: 5.0);
    await insertPoints('once', [
      (time: t0, speedMs: 10.0, accuracyM: 4.0, segmentStart: 0),
    ]);

    expect(
      await RideMaxSpeedHeal.runOncePerStart(
        heal: RideMaxSpeedHeal(pause: Duration.zero),
      ),
      1,
    );
    expect(
      await RideMaxSpeedHeal.runOncePerStart(
        heal: RideMaxSpeedHeal(pause: Duration.zero),
      ),
      0,
    );

    RideMaxSpeedHeal.resetForTesting();
    expect(
      await RideMaxSpeedHeal.runOncePerStart(heal: _ThrowingHeal()),
      0,
    );
  });
}

class _ThrowingHeal extends RideMaxSpeedHeal {
  @override
  Future<int> run() async => throw StateError('boom');
}

class _MutatingPointDao extends RidePointDao {
  _MutatingPointDao(this._db);
  final Database _db;

  @override
  Future<List<Map<String, dynamic>>> getForRide(String rideId) async {
    final pts = await super.getForRide(rideId);
    await _db.update(
      'rides',
      {'max_speed_ms': 18.0},
      where: 'id = ?',
      whereArgs: [rideId],
    );
    return pts;
  }
}
