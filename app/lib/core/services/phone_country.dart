import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_timezone/flutter_timezone.dart';

import '../constants/country_time_zones.dart';

const _channel = MethodChannel('throttleiq/phone');

/// The country the phone is in now (ISO 3166 code, upper case): the mobile
/// network's on Android, else the one its time zone belongs to. Not the
/// phone's region setting: many phones in Bangladesh are set to en_US.
/// Works offline and needs no permission. Null when neither says.
Future<String?> phoneCountry() async {
  String? network;
  try {
    network = await _channel
        .invokeMethod<String>('networkCountry')
        .timeout(const Duration(seconds: 1));
  } on Exception {
    // iPhone, or a tablet with no radio: the time zone decides.
  }
  if (network != null && network.length == 2) return network.toUpperCase();
  try {
    return countryOfTimeZone(await FlutterTimezone.getLocalTimezone()
        .timeout(const Duration(seconds: 1)));
  } on Exception {
    return null;
  }
}

String? countryOfTimeZone(String zone) {
  for (final MapEntry(:key, :value) in countryTimeZones.entries) {
    if (value.split(' ').contains(zone)) return key;
  }
  return null;
}

/// Stands in for [phoneCountry] in [phoneCountryProvider]; set by
/// `test/flutter_test_config.dart`.
@visibleForTesting
Future<String?> Function()? debugPhoneCountry;

/// Asked again each time a screen that needs it opens: riders cross borders.
final phoneCountryProvider = FutureProvider.autoDispose<String?>(
    (ref) => (debugPhoneCountry ?? phoneCountry)());
