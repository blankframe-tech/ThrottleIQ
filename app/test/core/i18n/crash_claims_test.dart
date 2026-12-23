import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/constants/sensor_constants.dart';

/// While crash alerts are off, the tour and Settings copy must not promise
/// crash detection or contact notification.
void main() {
  const keys = [
    'tourCockpitSafetyTitle',
    'tourCockpitSafetyBody',
    'emergencyContactsDescription',
    'rideTrackingModuleSubtitle',
    'rideTrackingOffWarningBody',
  ];
  final claim = RegExp(
    'notified|crash check|crash detection|crash is detected|'
    'জানানো হবে|দুর্ঘটনা যাচাই|শনাক্তকরণ বন্ধ.*ক্র্যাশ|ক্র্যাশ শনাক্তকরণ|দুর্ঘটনা ধরা পড়লে',
    caseSensitive: false,
  );

  for (final file in ['app_en.arb', 'app_bn.arb']) {
    test('$file makes no crash-alert promise', () {
      final arb = jsonDecode(File('lib/l10n/$file').readAsStringSync())
          as Map<String, dynamic>;
      for (final key in keys) {
        expect(arb[key], isNot(matches(claim)), reason: key);
      }
    },
        skip: SensorConstants.crashAlertsEnabled
            ? 'crash alerts are live'
            : false);
  }
}
