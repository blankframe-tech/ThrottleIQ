import '../../../../core/constants/sensor_constants.dart';

/// Pre-ride sensor readiness, 0–100: GPS 50, motion sensor 30, background
/// battery permission 20.
int telemetryHealthScore({
  required double? gpsAccuracyM,
  required bool imuAvailable,
  required bool batteryExempt,
}) {
  const good = SensorConstants.maxSpeedFixAccuracyM;
  const useless = 50.0;
  final gps = gpsAccuracyM == null
      ? 0.0
      : ((useless - gpsAccuracyM) / (useless - good)).clamp(0.0, 1.0);
  return (gps * 50).round() +
      (imuAvailable ? 30 : 0) +
      (batteryExempt ? 20 : 0);
}
