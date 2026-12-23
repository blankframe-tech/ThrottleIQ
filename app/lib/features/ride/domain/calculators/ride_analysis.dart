/// Per-ride analytics replayed from the stored track points. Pure.
///
/// Lean and g come from running [CorneringEstimator] over the points again.
/// Points are stored sparser than live GPS on straight, steady stretches, so
/// these are estimates; the ride's stored peaks stay the authority.
library;

import 'dart:math' as math;

import '../../../../core/constants/sensor_constants.dart';
import '../../../../core/utils/geo_math.dart';
import 'cornering_estimator.dart';
import 'elevation_profile.dart';
import 'speed_segments.dart';

/// One stored point, reduced to what the analysis reads.
class TrackSample {
  final DateTime time;
  final double lat;
  final double lng;
  final double speedMs;
  final double? headingDeg;
  final double? altitudeM;

  /// First point after a resume: the gap before it was a pause.
  final bool segmentStart;

  const TrackSample({
    required this.time,
    required this.lat,
    required this.lng,
    required this.speedMs,
    this.headingDeg,
    this.altitudeM,
    this.segmentStart = false,
  });

  /// From a `ride_points` row; null when the row has no usable time or fix.
  static TrackSample? fromRow(Map<String, dynamic> p) {
    final time = DateTime.tryParse(p['timestamp']?.toString() ?? '');
    final lat = (p['lat'] as num?)?.toDouble();
    final lng = (p['lng'] as num?)?.toDouble();
    if (time == null || lat == null || lng == null) return null;
    return TrackSample(
      time: time,
      lat: lat,
      lng: lng,
      speedMs: (p['speed_ms'] as num?)?.toDouble() ?? 0,
      headingDeg: (p['heading_deg'] as num?)?.toDouble(),
      altitudeM: (p['altitude_m'] as num?)?.toDouble(),
      segmentStart: p['segment_start'] == 1,
    );
  }
}

class CornerStats {
  final int total;
  final int left;
  final int right;
  final Duration longest;

  /// Share of moving time spent cornering, 0–1.
  final double leaningShare;

  const CornerStats({
    this.total = 0,
    this.left = 0,
    this.right = 0,
    this.longest = Duration.zero,
    this.leaningShare = 0,
  });
}

class RideAnalysis {
  /// One entry per input sample; null where there was no sustained reading.
  final List<CorneringReading?> readings;

  /// Seconds and metres per speed band.
  final Map<SpeedBand, double> bandSeconds;
  final Map<SpeedBand, double> bandMetres;
  final CornerStats corners;

  /// Times hard braking overlapped a deep lean.
  final int trailBrakeCount;

  /// Steepest climb in percent over at least [gradeWindowM]; null without
  /// enough altitude data.
  final double? maxGradePercent;

  /// Metres gained per minute while climbing; null without altitude data.
  final double? climbRateMPerMin;

  /// Coefficient of variation of moving speed; null with too few samples.
  final double? speedVariation;

  const RideAnalysis({
    required this.readings,
    required this.bandSeconds,
    required this.bandMetres,
    required this.corners,
    required this.trailBrakeCount,
    this.maxGradePercent,
    this.climbRateMPerMin,
    this.speedVariation,
  });

  static const double trailBrakeG = -0.35;
  static const double trailBrakeLeanDeg = 20;
  static const double gradeWindowM = 200;

  /// Heading change that reads as a corner, not GPS course jitter.
  static const double minCornerRateDegPerS = 6;

  /// A longer gap between points is a pause, not riding.
  static const double maxGapSeconds = 30;

  /// A shorter cornering run is noise.
  static const double minCornerSeconds = 1.5;

  /// Share of the ride's banded time in [band], 0–1.
  double timeShare(SpeedBand band) {
    final total = bandSeconds.values.fold<double>(0, (a, b) => a + b);
    return total > 0 ? (bandSeconds[band] ?? 0) / total : 0;
  }

  double distanceShare(SpeedBand band) {
    final total = bandMetres.values.fold<double>(0, (a, b) => a + b);
    return total > 0 ? (bandMetres[band] ?? 0) / total : 0;
  }

  static RideAnalysis of(List<TrackSample> samples) {
    final estimator = CorneringEstimator();
    final readings = <CorneringReading?>[];
    final seconds = {for (final b in SpeedBand.values) b: 0.0};
    final metres = {for (final b in SpeedBand.values) b: 0.0};
    final moving = <double>[];

    var corners = 0, left = 0, right = 0;
    var longest = 0.0, leaning = 0.0, movingSeconds = 0.0;
    var runSeconds = 0.0, runTurnDeg = 0.0;
    void endRun() {
      if (runSeconds >= minCornerSeconds) {
        corners++;
        runTurnDeg >= 0 ? right++ : left++;
        longest = math.max(longest, runSeconds);
        leaning += runSeconds;
      }
      runSeconds = 0;
      runTurnDeg = 0;
    }

    var trail = 0;
    var trailing = false;

    double? gradeStartAlt;
    var gradeRun = 0.0;
    double? maxGrade;
    var climbM = 0.0, climbSeconds = 0.0;
    var windowSeconds = 0.0;

    // Grade reads the same smoothed altitude as the elevation figures, and
    // nothing at all on a ride they call flat: raw GPS noise reads as hills.
    final rawAltitudes = [for (final s in samples) s.altitudeM];
    final hasClimb = (rideElevationGainLoss(rawAltitudes)?.gainM ?? 0) > 0;
    final smoothed = smoothAltitudes(rawAltitudes.whereType<double>().toList());
    var nextAltitude = 0;

    TrackSample? prev;
    for (final s in samples) {
      final alt = s.altitudeM == null ? null : smoothed[nextAltitude++];
      final reading = estimator.addFix(
          time: s.time, speedMs: s.speedMs, headingDeg: s.headingDeg);
      readings.add(reading);

      final braking = reading != null &&
          (reading.longitudinalG ?? 0) < trailBrakeG &&
          reading.leanDeg.abs() > trailBrakeLeanDeg;
      if (braking && !trailing) trail++;
      trailing = braking;

      if (s.speedMs >= SensorConstants.movingSpeedThresholdMs) {
        moving.add(s.speedMs);
      }

      final p = prev;
      prev = s;
      final dt =
          p == null ? 0.0 : s.time.difference(p.time).inMicroseconds / 1e6;
      final dist =
          p == null ? 0.0 : haversineMeters(p.lat, p.lng, s.lat, s.lng);
      // No fixes arrive while the bike is stopped, so a wait shows up as a
      // long interval that covered next to nothing.
      final stopped = !s.segmentStart &&
          dt > 3 &&
          dist / dt < SensorConstants.movingSpeedThresholdMs;
      if (p == null || dt <= 0 || dt > maxGapSeconds) {
        if (stopped) {
          seconds[SpeedBand.idle] = seconds[SpeedBand.idle]! + dt;
          metres[SpeedBand.idle] = metres[SpeedBand.idle]! + dist;
        }
        endRun();
        gradeStartAlt = alt;
        gradeRun = 0;
        windowSeconds = 0;
        continue;
      }
      final band = stopped ? SpeedBand.idle : speedBandForKmh(s.speedMs * 3.6);
      seconds[band] = seconds[band]! + dt;
      metres[band] = metres[band]! + dist;
      if (band != SpeedBand.idle) movingSeconds += dt;

      // From the track's own heading rate: a gyro axis only means yaw for
      // one way of mounting the phone.
      final a = p.headingDeg, b = s.headingDeg;
      final turn = a == null || b == null ? 0.0 : (b - a + 540) % 360 - 180;
      if (turn.abs() / dt >= minCornerRateDegPerS &&
          math.min(p.speedMs, s.speedMs) >= CorneringEstimator.minSpeedMs) {
        runSeconds += dt;
        runTurnDeg += turn;
      } else {
        endRun();
      }

      gradeStartAlt ??= alt;
      gradeRun += dist;
      windowSeconds += dt;
      if (gradeRun >= gradeWindowM && alt != null && gradeStartAlt != null) {
        final rise = alt - gradeStartAlt;
        final grade = rise / gradeRun * 100;
        // Steeper than 35% is altitude noise, not a road.
        if (grade.abs() <= 35) {
          if (rise > 0) {
            climbM += rise;
            climbSeconds += windowSeconds;
          }
          maxGrade = math.max(maxGrade ?? 0, grade);
        }
        gradeStartAlt = alt;
        gradeRun = 0;
        windowSeconds = 0;
      }
    }
    endRun();

    double? variation;
    if (moving.length >= 10) {
      final mean = moving.reduce((a, b) => a + b) / moving.length;
      final sq = moving.fold<double>(0, (t, v) => t + (v - mean) * (v - mean));
      variation = math.sqrt(sq / moving.length) / mean;
    }

    return RideAnalysis(
      readings: readings,
      bandSeconds: seconds,
      bandMetres: metres,
      corners: CornerStats(
        total: corners,
        left: left,
        right: right,
        longest: Duration(milliseconds: (longest * 1000).round()),
        leaningShare:
            movingSeconds > 0 ? (leaning / movingSeconds).clamp(0.0, 1.0) : 0,
      ),
      trailBrakeCount: trail,
      maxGradePercent: hasClimb ? maxGrade : null,
      climbRateMPerMin:
          hasClimb && climbSeconds > 0 ? climbM / (climbSeconds / 60) : null,
      speedVariation: variation,
    );
  }
}

/// Events per 100 km; null on rides too short to scale fairly.
double? per100Km(int count, double distanceM) =>
    distanceM >= 1000 ? count * 100000 / distanceM : null;

/// The five 0–100 axes of the rider skill radar; null where unmeasured.
class SkillScores {
  final int? braking;
  final int? throttle;
  final int? cornering;
  final int? pace;
  final int? speed;

  const SkillScores(
      {this.braking, this.throttle, this.cornering, this.pace, this.speed});

  /// A heuristic, like [computeRidingScore]: 100 minus weighted event rates.
  static SkillScores of({
    required double distanceM,
    required int hardBrakes,
    required int rapidAccels,
    required int? overspeeds,
    required double? maxLeanLeftDeg,
    required double? maxLeanRightDeg,
    required double? speedVariation,
  }) {
    int score(double penalty) => (100 - penalty).round().clamp(0, 100);
    int? rate(int? count, double weight) {
      if (count == null) return null;
      // Scored over at least 5 km: one quick start on a 1.5 km ride must not
      // read as "Throttle 0".
      final r = per100Km(
          count, distanceM >= 1000 ? math.max(distanceM, 5000) : distanceM);
      return r == null ? null : score(r * weight);
    }

    int? balance;
    final l = maxLeanLeftDeg, r = maxLeanRightDeg;
    // Under 10° either side the ride had no real corners to compare.
    if (l != null && r != null && math.max(l, r) >= 10) {
      balance = score((l - r).abs() / math.max(l, r) * 100);
    }
    return SkillScores(
      braking: rate(hardBrakes, 2),
      throttle: rate(rapidAccels, 2),
      cornering: balance,
      pace: speedVariation == null ? null : score(speedVariation * 100),
      speed: rate(overspeeds, 3),
    );
  }
}
