import '../../../../core/utils/geo_math.dart';

/// Laps past a start/finish point the rider drops. Pure.
///
/// A lap counts when the rider comes back within [radiusM] after having been
/// more than [armM] away, so idling on the line doesn't count.
class LapDetector {
  static const double radiusM = 30;
  static const double armM = 80;
  static const Duration minLap = Duration(seconds: 20);

  final double lat;
  final double lng;
  final List<Duration> laps = [];
  Duration _lapStart;
  bool _armed = false;

  LapDetector({required this.lat, required this.lng, required Duration at})
      : _lapStart = at;

  Duration? get best =>
      laps.isEmpty ? null : laps.reduce((a, b) => a < b ? a : b);

  /// [at] is ride time (pauses excluded). True when this fix closed a lap.
  bool add(double fixLat, double fixLng, Duration at) {
    final d = haversineMeters(lat, lng, fixLat, fixLng);
    if (d > armM) _armed = true;
    if (!_armed || d > radiusM || at - _lapStart < minLap) return false;
    laps.add(at - _lapStart);
    _lapStart = at;
    _armed = false;
    return true;
  }
}
