@Timeout(Duration(seconds: 30))
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/database/daos/auto_detection_dao.dart';
import 'package:throttleiq/core/database/database_helper.dart';
import 'package:throttleiq/features/ride/data/repositories/auto_ride_promoter.dart';
import 'package:throttleiq/features/ride/data/repositories/daily_ride_summary_repository.dart';
import 'package:throttleiq/features/ride/data/repositories/detected_odometer_credit.dart';

/// #261: finished auto-detected rides become ride rows, once, with the bike's
/// km counted once.
void main() {
  sqfliteFfiInit();
  late Database db;
  final dao = AutoDetectionDao();
  final t0 = DateTime(2026, 12, 10, 8);
  final later = t0.add(const Duration(hours: 2));

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    databaseFactory = databaseFactoryFfi;
    db = await databaseFactory.openDatabase(inMemoryDatabasePath);
    await db.execute('PRAGMA foreign_keys = ON');
    await DatabaseHelper.instance.createSchemaForTesting(db);
    DatabaseHelper.overrideDatabaseForTesting(db);
    await db.insert('bikes', {
      'id': 'b1',
      'user_id': 'u1',
      'brand': 'Bajaj',
      'model': 'Pulsar',
      'is_active': 1,
      'odometer_km': 1000.0,
      'created_at': DateTime(2026, 1, 1).toIso8601String(),
    });
  });

  tearDown(() async {
    DatabaseHelper.overrideDatabaseForTesting(null);
    await db.close();
  });

  /// A summarised, credited trip north at 36 km/h: 60 fixes, ~3 km, 5 min.
  Future<void> seedTrip(String id, DateTime start, {double lat0 = 23.8}) async {
    await dao.insertDetection(
        id: id, startedAt: start, triggerSource: 'activity', userId: 'u1');
    for (var i = 0; i < 60; i++) {
      await dao.appendFix(
        detectionId: id,
        timestamp: start.add(Duration(seconds: 5 * i)),
        lat: lat0 + i * 0.00045,
        lng: 90.4,
        speedMs: 10,
        accuracyM: 5,
      );
    }
    await db.update('auto_detections', {'status': 'summarized'},
        where: 'id = ?', whereArgs: [id]);
    await DetectedOdometerCredit()
        .creditDetection(userId: 'u1', detectionId: id);
  }

  Future<Map<String, Object?>> bike() async =>
      (await db.query('bikes', where: 'id = ?', whereArgs: ['b1'])).single;

  test('a jam-split trip becomes one auto ride; km move, not double', () async {
    await seedTrip('d1', t0);
    // 10 min stuck in a jam, then the second fragment.
    await seedTrip('d2', t0.add(const Duration(minutes: 15)), lat0: 23.83);
    final creditedKm = (await bike())['odometer_km'] as double;
    expect(creditedKm, greaterThan(1005));

    final ids = await AutoRidePromoter().promoteFinished('u1', now: later);
    expect(ids, hasLength(1));

    final ride = (await db.query('rides')).single;
    expect(ride['is_auto'], 1);
    expect(ride['bike_confidence'], 'low');
    expect(ride['status'], 'completed');
    final distance = (ride['distance_m'] as num).toDouble();
    expect(distance, greaterThan(5000));
    expect(
        await db.query('ride_points',
            where: 'ride_id = ?', whereArgs: [ids.single]),
        isNotEmpty);

    // The odometer credit moved into the ride totals.
    final b = await bike();
    expect(b['odometer_km'], closeTo(1000, 1e-6));
    expect(b['total_distance_m'], closeTo(distance, 1e-6));
    expect(b['ride_count'], 1);
    expect(await db.query('detection_odometer_credits'), isEmpty);

    // Detections are used up, so a second run (or a deleted ride) adds nothing.
    final detections = await db.query('auto_detections');
    expect(detections.map((d) => d['status']), everyElement('reconciled'));
    expect(await db.query('auto_fixes'), isEmpty);
    expect(await AutoRidePromoter().promoteFinished('u1', now: later), isEmpty);

    // The day's summary counts it once, as a ride on record.
    final day = await DailyRideSummaryRepository().summaryFor('u1', t0);
    expect(day.recordedRideCount, 1);
    expect(day.detectedRideCount, 0);
  });

  test('a gap the bike covered unseen cannot push average above max', () async {
    await seedTrip('d1', t0);
    // Picks up 8 km further on: distance counts it, moving time does not.
    await seedTrip('d2', t0.add(const Duration(minutes: 15)), lat0: 23.9);
    await AutoRidePromoter().promoteFinished('u1', now: later);

    final ride = (await db.query('rides')).single;
    expect(ride['avg_speed_ms'] as num,
        lessThanOrEqualTo(ride['max_speed_ms'] as num));
  });

  test('a ride that may still continue is left alone', () async {
    await seedTrip('d1', t0);
    final soon = t0.add(const Duration(minutes: 15));
    expect(await AutoRidePromoter().promoteFinished('u1', now: soon), isEmpty);
    expect(await db.query('rides'), isEmpty);
  });

  test('nothing is promoted while a detection is recording', () async {
    await seedTrip('d1', t0);
    await dao.insertDetection(
        id: 'live', startedAt: later, triggerSource: 'activity', userId: 'u1');
    expect(await AutoRidePromoter().promoteFinished('u1', now: later), isEmpty);
    expect(await db.query('rides'), isEmpty);
  });
}
