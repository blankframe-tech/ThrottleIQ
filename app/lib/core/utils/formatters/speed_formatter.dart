import '../../../features/maintenance/presentation/widgets/maintenance_format.dart'
    show inRiderUnit;

/// Ride figures in the rider's unit; [imperial] is the km/mi choice
/// (`maintenanceImperialProvider`). The values passed in are always metric.
class SpeedFormatter {
  static String distanceUnit(bool imperial) => imperial ? 'mi' : 'km';
  static String speedUnit(bool imperial) => imperial ? 'mph' : 'km/h';

  static String fromMs(double ms, {bool imperial = false}) =>
      kmh(ms * 3.6, imperial: imperial);

  static String kmh(double kmh, {bool imperial = false}) =>
      '${inRiderUnit(kmh, imperial).toStringAsFixed(0)} ${speedUnit(imperial)}';

  /// One decimal, whatever the length: "12.3 km".
  static String km(double km, {bool imperial = false}) =>
      '${inRiderUnit(km, imperial).toStringAsFixed(1)} ${distanceUnit(imperial)}';

  static String distanceKm(double meters, {bool imperial = false}) {
    final km = meters / 1000;
    if (imperial) return '${inRiderUnit(km, true).toStringAsFixed(2)} mi';
    if (km < 1) return '${meters.toStringAsFixed(0)} m';
    return '${km.toStringAsFixed(2)} km';
  }

  static String durationFromSeconds(int seconds) {
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    final s = seconds % 60;
    if (h > 0) return '${h}h ${m.toString().padLeft(2, '0')}m';
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  static String durationFromDuration(Duration d) =>
      durationFromSeconds(d.inSeconds);
}
