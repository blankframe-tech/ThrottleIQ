import 'dart:async';

import 'package:throttleiq/core/services/phone_country.dart';

/// Runs before every test file. The real country lookup waits on timers no
/// widget test outlives, so tests start with an unknown country; override
/// [phoneCountryProvider] to pick one.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  debugPhoneCountry = () async => null;
  await testMain();
}
