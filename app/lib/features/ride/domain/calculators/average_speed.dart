import '../../../../core/constants/sensor_constants.dart';

/// Average speed for a completed ride.
///
/// Deliberately **distance ÷ moving time**, not the mean of the per-fix speed
/// samples the app used to report. The old mean-of-samples number was
/// dragged toward zero by every fix taken at a red light: GPS keeps emitting
/// ~1 Hz while the bike sits still, so a commute with a lot of traffic
/// reported an average far below anything the rider experienced. Excluding
/// stopped time makes the figure mean "how fast was I actually going when I
/// was going", which is what riders read it as — and it matches how every
/// other tracking app defines it.
///
/// Pure so it can be tested directly; see `average_speed_test.dart`.
double averageSpeedMs({
  required double distanceM,
  required int movingSeconds,
  double? maxSpeedMs,
}) {
  if (movingSeconds <= 0 || distanceM <= 0) return 0;
  final speed = distanceM / movingSeconds;
  if (maxSpeedMs != null && maxSpeedMs > 0 && speed > maxSpeedMs) {
    return maxSpeedMs;
  }
  return speed;
}

/// A single GPS fix reduced to what the moving-time calculation needs.
/// [distanceM] is the distance covered since the previous fix.
typedef SpeedSample = ({DateTime time, double speedMs, double distanceM});

/// Milliseconds spent actually moving across [samples], by the same per-gap
/// rule as the live recorder ([movingMsForGap]), so a resumed or replayed
/// ride reports the moving time it would have recorded live. The exception:
/// gaps beyond [maxGapSeconds] are never credited here, since between stored
/// fixes they are usually an app kill, not a tunnel.
int movingMilliseconds(
  List<SpeedSample> samples, {
  double thresholdMs = SensorConstants.movingSpeedThresholdMs,
  int maxGapSeconds = 60,
}) {
  var totalMs = 0;
  for (var i = 1; i < samples.length; i++) {
    final gapMs =
        samples[i].time.difference(samples[i - 1].time).inMilliseconds;
    if (gapMs > maxGapSeconds * 1000) continue;
    totalMs += movingMsForGap(
      gapMs: gapMs,
      prevSpeedMs: samples[i - 1].speedMs,
      speedMs: samples[i].speedMs,
      distanceM: samples[i].distanceM,
      thresholdMs: thresholdMs,
      maxGapSeconds: maxGapSeconds,
    );
  }
  return totalMs;
}

/// [movingMilliseconds], rounded to seconds.
int movingSeconds(
  List<SpeedSample> samples, {
  double thresholdMs = SensorConstants.movingSpeedThresholdMs,
  int maxGapSeconds = 60,
}) {
  final ms = movingMilliseconds(samples,
      thresholdMs: thresholdMs, maxGapSeconds: maxGapSeconds);
  return (ms / 1000).round();
}

/// Moving milliseconds to credit for the gap between two consecutive live
/// fixes, as the recorder sees them.
///
/// Short gaps (a normal fix interval, ≤ 3 s) count whole when the fix that
/// ends them is moving. Longer gaps used to follow that rule too, so a rider parked at a light who pulled
/// away as the next fix landed was credited the whole wait (up to
/// [maxGapSeconds]) as moving time (§78.11). Now a longer gap counts only
/// the part the distance covered at the mean of the two end speeds explains,
/// even when both ends are moving: a stopped bike sends no fixes, so the last
/// fix before a light and the first after it can both read above walking pace.
///
/// Gaps beyond [maxGapSeconds] (tunnel, suspended app) keep their original
/// treatment: credited only if the distance covered implies real travel.
int movingMsForGap({
  required int gapMs,
  required double prevSpeedMs,
  required double speedMs,
  required double distanceM,
  double thresholdMs = SensorConstants.movingSpeedThresholdMs,
  int maxGapSeconds = 60,
}) {
  if (gapMs <= 0) return 0;
  final moving = speedMs >= thresholdMs;

  if (gapMs <= 3000) return moving ? gapMs : 0;

  if (gapMs <= maxGapSeconds * 1000) {
    final avg = (prevSpeedMs + speedMs) / 2;
    if (avg <= 0 || distanceM <= 0) return 0;
    return (distanceM / avg * 1000).round().clamp(0, gapMs);
  }

  if (distanceM > 50.0) {
    final gapSeconds = gapMs / 1000.0;
    if (distanceM / gapSeconds >= thresholdMs) return gapMs;
    final estimatedSeconds = (distanceM / 5.0).clamp(1.0, gapSeconds);
    return (estimatedSeconds * 1000).round();
  }
  return 0;
}
