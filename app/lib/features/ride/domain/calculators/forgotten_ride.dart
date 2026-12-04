/// Remembers when the bike last moved at vehicle speed, so a ride the rider
/// forgot to end can be cut back to that moment: the walk, the lift to the
/// 12th floor and the hours on a desk stay out of its distance, time and
/// elevation.
///
/// Walking, a lift or GPS drift never reach [vehicleSpeedMs]; a phone with no
/// fixes at all (indoors) never updates [lastMoveAt] either.
class ForgottenRideWatch {
  ForgottenRideWatch(this.lastMoveAt);

  /// ~11 km/h: faster than walking or a jog, slower than any real riding.
  static const vehicleSpeedMs = 3.0;

  /// Fixes in a row at [vehicleSpeedMs], so one GPS speed spike while the
  /// phone sits still doesn't count as riding.
  static const runLength = 3;

  /// Still this long and the ride counts as forgotten.
  static const idleLimit = Duration(minutes: 5);

  /// The last vehicle-speed fix, or the start of the watch.
  DateTime lastMoveAt;

  /// Whether any vehicle-speed run was seen. Without one there is no ride to
  /// keep, so [cutoff] never offers to cut it down to nothing.
  bool moved = false;

  int _run = 0;

  /// Seeds a watch from a ride's stored fixes (chronological), for a ride
  /// restored after the app was killed.
  factory ForgottenRideWatch.fromFixes(
      List<({DateTime time, double speedMs})> fixes) {
    final watch = ForgottenRideWatch(fixes.first.time);
    for (final f in fixes) {
      watch.addFix(f.time, f.speedMs);
    }
    return watch;
  }

  void addFix(DateTime time, double speedMs) {
    _run = speedMs >= vehicleSpeedMs ? _run + 1 : 0;
    if (_run >= runLength) {
      lastMoveAt = time;
      moved = true;
    }
  }

  /// When the bike stopped, if it has been still for [idleLimit] by [now];
  /// null while riding (or in a short stop).
  DateTime? cutoff(DateTime now) =>
      moved && now.difference(lastMoveAt) >= idleLimit ? lastMoveAt : null;
}
