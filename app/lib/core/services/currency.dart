import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/country_currencies.dart';
import '../database/database_helper.dart';
import '../utils/error_reporter.dart';
import '../utils/formatters/money.dart';
import 'phone_country.dart';

const kCurrencyPrefKey = 'currency';

/// Any amount typed on this phone, and any sign the app was in use.
const _usageSql = '''
  SELECT
    EXISTS(SELECT 1 FROM fuel_logs)
      OR EXISTS(SELECT 1 FROM maintenance_logs WHERE cost > 0 OR visit_total > 0)
      OR EXISTS(SELECT 1 FROM bike_notes WHERE cost > 0)
      OR EXISTS(SELECT 1 FROM bike_maintenance_configs WHERE typical_cost > 0)
      OR EXISTS(SELECT 1 FROM bike_running_costs WHERE fuel_price_per_litre > 0)
      AS has_money,
    EXISTS(SELECT 1 FROM bikes) OR EXISTS(SELECT 1 FROM rides) AS in_use
''';

/// The currency (ISO 4217) this phone's amounts are labelled with.
///
/// Decided once and saved, so a trip abroad doesn't relabel old bills. `main`
/// awaits this before the app, and so cloud sync, starts: synced amounts would
/// look like ones typed here.
///  * Amounts already on the phone were typed under ৳, so ৳ stays.
///  * So does an app already in use, without amounts, on a phone set to
///    Bangladesh: that rider may only be travelling.
///  * Anyone else gets the currency of the country the phone is in.
Future<String> loadCurrency({
  Future<String?> Function() country = phoneCountry,
  bool Function() signedIn = _signedIn,
  List<Locale>? phoneLocales,
}) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(kCurrencyPrefKey);
    if (saved != null) return saved;
    final db = await DatabaseHelper.instance.database;
    final usage = (await db.rawQuery(_usageSql)).single;
    final inUse = usage['in_use'] == 1 || signedIn();
    final setToBangladesh =
        (phoneLocales ?? PlatformDispatcher.instance.locales)
            .any((l) => l.countryCode == 'BD');
    final currency = usage['has_money'] == 1 || (inUse && setToBangladesh)
        ? kTaka
        : currencyOfCountry(await country());
    // An unknown country saves nothing: asked again at the next start.
    if (currency == null) return kTaka;
    await prefs.setString(kCurrencyPrefKey, currency);
    return currency;
  } catch (e, st) {
    // Nothing saved: the next start decides.
    reportNonFatal(e, st, reason: 'Currency: load failed');
    return kTaka;
  }
}

bool _signedIn() =>
    Firebase.apps.isNotEmpty && FirebaseAuth.instance.currentUser != null;

/// For code without a `ref`, like the home-screen widgets.
Future<String> savedCurrency() async =>
    (await SharedPreferences.getInstance()).getString(kCurrencyPrefKey) ??
    kTaka;

/// The currency every amount is shown in. `main` overrides it with what
/// [loadCurrency] returned, so no screen starts on the wrong symbol.
final currencyProvider = StateNotifierProvider<CurrencyNotifier, String>(
    (ref) => CurrencyNotifier(kTaka));

class CurrencyNotifier extends StateNotifier<String> {
  CurrencyNotifier(super.state);

  /// Relabels the amounts; never converts them.
  Future<void> set(String currency) async {
    state = currency;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(kCurrencyPrefKey, currency);
    } catch (e, st) {
      reportNonFatal(e, st, reason: 'Currency: save failed');
    }
  }
}
