import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:geolocator/geolocator.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/error_reporter.dart';
import '../../domain/calculators/telemetry_health.dart';

typedef _Health = ({double? gpsM, bool imu, bool battery});

/// "Check sensors" on the Record screen. Runs only when tapped, never asks
/// for a permission and never blocks a ride.
class TelemetryHealthButton extends StatelessWidget {
  const TelemetryHealthButton({super.key});

  static Future<double?> _gps() async {
    try {
      final p = await Geolocator.checkPermission();
      if (p != LocationPermission.always &&
          p != LocationPermission.whileInUse) {
        return null;
      }
      final fix = await Geolocator.getCurrentPosition(
          timeLimit: const Duration(seconds: 8));
      return fix.accuracy;
    } catch (e, st) {
      reportSilently(e, st, where: 'sensorCheck.gps');
      return null; // shown as "no fix"
    }
  }

  static Future<bool> _imu() async {
    try {
      await accelerometerEventStream()
          .first
          .timeout(const Duration(seconds: 2));
      return true;
    } catch (e, st) {
      reportSilently(e, st, where: 'sensorCheck.imu');
      return false;
    }
  }

  static Future<bool> _battery() async {
    if (!Platform.isAndroid) return true;
    try {
      return await FlutterForegroundTask.isIgnoringBatteryOptimizations;
    } catch (e, st) {
      reportSilently(e, st, where: 'sensorCheck.battery');
      return false;
    }
  }

  static Future<_Health> _check() async {
    final gps = _gps(), imu = _imu(), battery = _battery();
    return (gpsM: await gps, imu: await imu, battery: await battery);
  }

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {
        final check = _check();
        unawaited(showModalBottomSheet<void>(
          context: context,
          backgroundColor: context.palette.surface,
          builder: (_) => _Sheet(check),
        ));
      },
      icon: const Icon(Icons.sensors, size: 18),
      label: Text(context.l10n.sensorCheckAction),
    );
  }
}

class _Sheet extends StatelessWidget {
  final Future<_Health> check;
  const _Sheet(this.check);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: FutureBuilder<_Health>(
          future: check,
          builder: (context, snap) {
            final h = snap.data;
            if (h == null) {
              return const SizedBox(
                  height: 120,
                  child: Center(child: CircularProgressIndicator()));
            }
            final score = telemetryHealthScore(
              gpsAccuracyM: h.gpsM,
              imuAvailable: h.imu,
              batteryExempt: h.battery,
            );
            Widget line(bool ok, String text) => ListTile(
                  dense: true,
                  leading: Icon(
                      ok ? Icons.check_circle : Icons.warning_amber_rounded,
                      color: ok
                          ? context.palette.success
                          : context.palette.warning),
                  title: Text(text),
                );
            final gps = h.gpsM;
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.sensorCheckScore(score),
                    style: Theme.of(context).textTheme.titleLarge),
                line(
                    gps != null && gps <= 20,
                    gps == null
                        ? l10n.sensorCheckNoGps
                        : l10n.sensorCheckGps(gps.round())),
                line(h.imu,
                    h.imu ? l10n.sensorCheckImuOk : l10n.sensorCheckImuMissing),
                line(
                    h.battery,
                    h.battery
                        ? l10n.sensorCheckBatteryOk
                        : l10n.sensorCheckBatteryLimited),
              ],
            );
          },
        ),
      ),
    );
  }
}
