import 'package:flutter/foundation.dart' show debugPrint;
import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/constants/sensor_constants.dart';
import '../../../../core/database/daos/auto_detection_dao.dart';
import '../../../../core/database/daos/bike_dao.dart';
import '../../../../core/database/database_helper.dart';
import '../../domain/calculators/auto_ride_reconciler.dart';
import '../../domain/calculators/average_speed.dart';
import '../../domain/calculators/daily_ride_summary.dart';
import '../../domain/calculators/elevation_profile.dart';
import '../../domain/entities/ride_entity.dart';
import '../models/ride_model.dart';
import 'daily_ride_summary_repository.dart';

/// Turns finished auto-detected rides into ride rows (`is_auto = 1`), so they
/// show in the Rides list, the stats and the charts like any recorded ride
/// (#261).
///
/// What becomes a ride is the daily summary's merged ride, not each
/// background detection: fragments split by a Dhaka jam are joined first
/// ([clusterDaySegments]), which is why detections stopped being ride rows in
/// 2026-10. A ride is only promoted once it is over: no detection is still
/// recording, and nothing has been detected for [SensorConstants.
/// autoRideMergeGap] after it, so a later fragment can't join it.
///
/// Bike km stay counted once. A summarised detection's km were already put on
/// the bike's `odometer_km` by `DetectedOdometerCredit`; promoting moves that
/// credit into the bike's ride totals (the place every ride's km live, and the
/// place a delete or bike change takes them back from).
///
/// Each detection used ends `reconciled` with its fixes dropped (they are the
/// ride's points now), so a deleted auto ride does not come back.
class AutoRidePromoter {
  AutoRidePromoter({
    DailyRideSummaryRepository? summaries,
    AutoDetectionDao? detectionDao,
    AutoRideReconciler? reconciler,
  })  : _summaries = summaries ?? DailyRideSummaryRepository(),
        _detectionDao = detectionDao ?? AutoDetectionDao(),
        _reconciler = reconciler ?? AutoRideReconciler();

  final DailyRideSummaryRepository _summaries;
  final AutoDetectionDao _detectionDao;
  final AutoRideReconciler _reconciler;

  /// How far back to look: the fix retention window, the oldest detections
  /// that still have the fixes a ride needs.
  static const lookback = Duration(days: 14);

  /// Promotes every finished detected ride of [userId]'s. Returns the new
  /// ride ids. Never throws: a failure leaves the detections summarised, and
  /// the next run tries again.
  Future<List<String>> promoteFinished(String userId, {DateTime? now}) async {
    try {
      final at = now ?? DateTime.now();
      if (await _detectionDao.currentRecording() != null) return const [];
      final clusters =
          await _summaries.clustersBetween(userId, at.subtract(lookback), at);

      // A detection split by a recorded ride can sit in two clusters. Its
      // fixes are dropped on promotion, so leave those to the summary.
      final seen = <String, int>{};
      for (final c in clusters) {
        for (final id in {for (final s in c.segments) s.detectionId}) {
          if (id != null) seen[id] = (seen[id] ?? 0) + 1;
        }
      }

      final promoted = <String>[];
      for (final c in clusters) {
        if (c.hasRecorded || !c.passesRideGate) continue;
        if (c.end.add(SensorConstants.autoRideMergeGap).isAfter(at)) continue;
        final ids = {for (final s in c.segments) s.detectionId!};
        if (ids.any((id) => seen[id]! > 1)) continue;
        final rideId = await _promote(userId, c, ids);
        if (rideId != null) promoted.add(rideId);
      }
      return promoted;
    } catch (e) {
      debugPrint('[auto-ride-promoter] skipped: $e');
      return const [];
    }
  }

  Future<String?> _promote(
      String userId, RideCluster c, Set<String> detectionIds) async {
    final fixes = [for (final s in c.segments) ...?s.fixes]
      ..sort((a, b) => a.timestamp.compareTo(b.timestamp));
    final measured = _reconciler.measure(fixes);
    if (measured == null || measured.points.isEmpty) return null;

    final db = await DatabaseHelper.instance.database;
    final idList = detectionIds.toList();
    final marks = List.filled(idList.length, '?').join(',');
    final credits = await db.query('detection_odometer_credits',
        where: 'detection_id IN ($marks)', whereArgs: idList);
    final bikeId = credits.firstOrNull?['bike_id'] as String? ??
        await _activeBikeId(db, userId);
    if (bikeId == null) return null;

    final distanceM = c.distanceM;
    final moving = c.movingSeconds;
    final elevation = rideElevationGainLoss([
      for (final p in measured.points) (p['altitude_m'] as num?)?.toDouble(),
    ]);
    final ride = RideEntity(
      id: const Uuid().v4(),
      userId: userId,
      bikeId: bikeId,
      startTime: c.start,
      endTime: c.end,
      distanceM: distanceM,
      // Clamped to the max: distance includes detection gaps, moving time
      // doesn't.
      avgSpeedMs: moving > 0
          ? averageSpeedMs(
              distanceM: distanceM,
              movingSeconds: moving,
              maxSpeedMs: c.maxSpeedMs)
          : null,
      maxSpeedMs: c.maxSpeedMs,
      durationSeconds: c.rideSeconds,
      movingSeconds: moving,
      hardBrakeCount: measured.hardBrakeCount,
      rapidAccelCount: measured.rapidAccelCount,
      highJerkCount: measured.highJerkCount,
      elevationGainM: elevation?.gainM,
      elevationLossM: elevation?.lossM,
      status: RideStatus.completed,
      isAuto: true,
      // The active bike is a guess; BikeConfirmationCard asks riders with
      // more than one bike.
      bikeConfidence: BikeAttributionConfidence.low,
    );

    await db.transaction((txn) async {
      for (final credit in credits) {
        await txn.rawUpdate('''
          UPDATE bikes SET
            odometer_km = MAX(0, COALESCE(odometer_km, 0) - ?),
            synced = 0
          WHERE id = ?
        ''', [(credit['distance_m'] as num) / 1000, credit['bike_id']]);
      }
      await txn.delete('detection_odometer_credits',
          where: 'detection_id IN ($marks)', whereArgs: idList);
      await txn.insert('rides', RideModel.toMap(ride));
      await txn.rawUpdate('''
        UPDATE bikes SET
          total_distance_m = total_distance_m + ?,
          ride_count = ride_count + 1,
          synced = 0
        WHERE id = ?
      ''', [distanceM, bikeId]);
      final batch = txn.batch();
      for (final p in measured.points) {
        batch.insert('ride_points', {...p, 'ride_id': ride.id},
            conflictAlgorithm: ConflictAlgorithm.ignore);
      }
      // What AutoDetectionDao.markReconciled does, inside this transaction.
      batch.update(
        'auto_detections',
        {'status': AutoDetectionStatus.reconciled, 'ride_id': ride.id},
        where: 'id IN ($marks)',
        whereArgs: idList,
      );
      batch.delete('auto_fixes',
          where: 'detection_id IN ($marks)', whereArgs: idList);
      await batch.commit(noResult: true);
    });
    return ride.id;
  }

  Future<String?> _activeBikeId(Database db, String userId) async {
    final rows = await db.query('bikes',
        columns: ['id'],
        // Hibernated bikes are parked: never credit a ride to one (#304).
        where: 'user_id = ? AND ${BikeDao.kRideableBike}',
        whereArgs: [userId],
        orderBy: 'is_active DESC, last_ride_at DESC',
        limit: 1);
    return rows.firstOrNull?['id'] as String?;
  }
}
