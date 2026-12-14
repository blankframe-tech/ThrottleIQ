import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/sensor_constants.dart';
import '../../../../core/database/daos/ride_point_dao.dart';
import '../../../../core/database/database_helper.dart';
import '../../domain/calculators/ride_resume.dart';

/// One-off, versioned heal for finished rides whose stored `max_speed_ms`
/// cannot be explained by their saved `ride_points` (#259).
///
/// Rides saved before #257/#258 can carry a transient GPS spike (e.g. 65.9 m/s
/// thinned out of `ride_points`) that stayed below the 70 m/s cap in
/// `RideDao._sanitizeAndHealRides`.
///
/// Modelled on `ElevationBackfill`:
/// * runs at most once per app start ([runOncePerStart]) and once per
///   [currentVersion] (via [prefsVersionKey] in [SharedPreferences]);
/// * skips rides without saved `speed_ms > 0` points (e.g. cloud-downloaded
///   rides whose trail has not been fetched);
/// * computes a conservative physical ceiling across thinned gaps (at most
///   [maxThinGapSeconds] of unpersisted fixes at
///   [SensorConstants.maxPhysicalAccelMs2]), so real peaks thinned by
///   `RecordingCadencePolicy` are never overwritten;
/// * only ever lowers `max_speed_ms` to `max(rebuildRideAggregates, avg_speed_ms)`,
///   sets `synced = 0` so the Firestore ride doc updates via
///   `rides_touch_updated_at`, and guards against concurrent writes.
class RideMaxSpeedHeal {
  RideMaxSpeedHeal({
    RidePointDao? pointDao,
    this.batchSize = 10,
    this.pause = const Duration(milliseconds: 200),
  }) : _pointDao = pointDao ?? RidePointDao();

  static const prefsVersionKey = 'ride_max_speed_heal_version';
  static const currentVersion = 1;

  /// `RecordingCadencePolicy` persists a steady fix at least every 5 s.
  static const double maxThinGapSeconds = 5.0;

  /// Tolerance (m/s) above the physical ceiling to avoid floating-point churn.
  static const double toleranceMs = 0.5;

  final RidePointDao _pointDao;
  final int batchSize;
  final Duration pause;

  static bool _ranThisStart = false;

  /// Runs [run] the first time it's called in this process; later calls
  /// return 0 without touching preferences or the database.
  static Future<int> runOncePerStart({RideMaxSpeedHeal? heal}) async {
    if (_ranThisStart) return 0;
    _ranThisStart = true;
    try {
      return await (heal ?? RideMaxSpeedHeal()).run();
    } catch (e, s) {
      debugPrint('[RideMaxSpeedHeal] failed: $e\n$s');
      return 0;
    }
  }

  @visibleForTesting
  static void resetForTesting() => _ranThisStart = false;

  /// One pass when [prefsVersionKey] < [currentVersion]. Returns the number
  /// of rides healed.
  Future<int> run() async {
    final prefs = await SharedPreferences.getInstance();
    if ((prefs.getInt(prefsVersionKey) ?? 0) >= currentVersion) return 0;

    final db = await DatabaseHelper.instance.database;
    final rows = await db.rawQuery('''
      SELECT r.id, r.max_speed_ms, r.avg_speed_ms
      FROM rides r
      WHERE r.status IN ('completed', 'crash')
        AND r.max_speed_ms > 0
        AND EXISTS (
          SELECT 1 FROM ride_points p
          WHERE p.ride_id = r.id AND p.speed_ms > 0
        )
      ORDER BY r.start_time DESC
    ''');

    var healedCount = 0;
    for (var i = 0; i < rows.length; i += batchSize) {
      if (i > 0 && pause > Duration.zero) await Future<void>.delayed(pause);
      final batch = rows.skip(i).take(batchSize);
      for (final row in batch) {
        final id = row['id'] as String;
        final stored = (row['max_speed_ms'] as num?)?.toDouble();
        if (stored == null || !stored.isFinite || stored <= 0) continue;
        final avgSpeed = (row['avg_speed_ms'] as num?)?.toDouble();

        final points = await _pointDao.getForRide(id);
        if (points.isEmpty) continue;

        final parsed = _parsePoints(points);
        if (parsed.fixes.isEmpty) continue;

        final ceiling = physicalMaxSpeedCeiling(
          parsed.fixes,
          segmentStartIndices: parsed.segmentStartIndices,
        );
        if (stored <= ceiling + toleranceMs) continue;

        final aggregates = rebuildRideAggregates(
          parsed.fixes,
          segmentStartIndices: parsed.segmentStartIndices,
        );
        var healed = aggregates.maxSpeedMs;
        if (avgSpeed != null && avgSpeed.isFinite && avgSpeed > healed) {
          healed = avgSpeed;
        }
        if (!healed.isFinite || healed <= 0 || healed >= stored) continue;

        // Guard on the exact stored value so a concurrent edit is never clobbered.
        // Setting synced = 0 lets `rides_touch_updated_at` bump `updated_at`
        // so SyncManager uploads the healed value.
        final updated = await db.update(
          'rides',
          {'max_speed_ms': healed, 'synced': 0},
          where: 'id = ? AND max_speed_ms = ?',
          whereArgs: [id, stored],
        );
        if (updated > 0) {
          healedCount += updated;
          debugPrint(
            '[RideMaxSpeedHeal] healed ride $id max_speed_ms: $stored -> $healed',
          );
        }
      }
    }

    await prefs.setInt(prefsVersionKey, currentVersion);
    return healedCount;
  }

  /// Upper bound on true speed (m/s) across [fixes], accounting for any single
  /// unpersisted fix skipped within [maxThinGapSeconds] at
  /// [SensorConstants.maxPhysicalAccelMs2] without crossing [segmentStartIndices].
  @visibleForTesting
  static double physicalMaxSpeedCeiling(
    List<StoredFix> fixes, {
    Set<int> segmentStartIndices = const {},
  }) {
    const a = SensorConstants.maxPhysicalAccelMs2;
    var ceiling = 0.0;
    for (final f in fixes) {
      final v = _plausibleSpeed(f.speedMs);
      if (v != null && v > ceiling) ceiling = v;
    }
    for (var i = 0; i < fixes.length - 1; i++) {
      if (segmentStartIndices.contains(i + 1)) continue;
      final vi = _plausibleSpeed(fixes[i].speedMs);
      final vj = _plausibleSpeed(fixes[i + 1].speedMs);
      if (vi == null || vj == null) continue;
      final dt =
          fixes[i + 1].time.difference(fixes[i].time).inMilliseconds / 1000.0;
      if (dt <= 0) continue;
      final w = math.min(dt, maxThinGapSeconds);
      final s = ((vj - vi + a * dt) / (2 * a)).clamp(0.0, w);
      final peak = math.min(vi + a * s, vj + a * (dt - s));
      if (peak > ceiling) ceiling = peak;
    }
    return ceiling;
  }

  static double? _plausibleSpeed(double speed) => speed.isFinite &&
          speed >= 0 &&
          speed <= SensorConstants.maxPlausibleSpeedMs
      ? speed
      : null;

  static ({List<StoredFix> fixes, Set<int> segmentStartIndices}) _parsePoints(
    List<Map<String, dynamic>> points,
  ) {
    final fixes = <StoredFix>[];
    final segmentStarts = <int>{};
    for (final p in points) {
      final time = DateTime.tryParse(p['timestamp'] as String? ?? '');
      final lat = (p['lat'] as num?)?.toDouble();
      final lng = (p['lng'] as num?)?.toDouble();
      if (time == null || lat == null || lng == null) continue;
      if ((p['segment_start'] as num?) == 1) {
        segmentStarts.add(fixes.length);
      }
      fixes.add((
        time: time,
        lat: lat,
        lng: lng,
        speedMs: (p['speed_ms'] as num?)?.toDouble() ?? 0,
        accuracyM: (p['accuracy_m'] as num?)?.toDouble(),
      ));
    }
    return (fixes: fixes, segmentStartIndices: segmentStarts);
  }
}
