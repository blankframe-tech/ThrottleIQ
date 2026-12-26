import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

import '../../features/maintenance/domain/calculators/fuel_units.dart';
import '../../features/maintenance/presentation/widgets/maintenance_format.dart'
    show kMaintenanceImperialPrefKey;
import '../database/database_helper.dart';
import '../utils/error_reporter.dart';
import 'phone_country.dart';

const _ukFuelPrefKey = 'units_uk_fuel';

/// The rider's km/mi choice, made for them once when they never chose: miles
/// in the US and GB, km elsewhere and for an install that already has data.
/// Saved, so a trip abroad doesn't flip it. Runs before the first frame and
/// before cloud sync, so no screen shows the wrong unit first and synced
/// bikes don't count as data. An unknown country saves nothing: asked again
/// at the next start.
Future<bool> loadUnitChoice({
  Future<String?> Function() country = phoneCountry,
  Future<bool> Function() hasData = _hasData,
}) async {
  bool? imperial;
  try {
    final prefs = await SharedPreferences.getInstance();
    imperial = prefs.getBool(kMaintenanceImperialPrefKey);
    final uk = prefs.getBool(_ukFuelPrefKey);
    FuelUnits.uk = uk ?? false;
    if (imperial == true && uk != null) return true;
    if (imperial == null && await hasData()) {
      imperial = false;
      await prefs.setBool(kMaintenanceImperialPrefKey, false);
    }
    if (imperial == false) {
      // Nothing on screen depends on it, so don't hold the first frame. Kept
      // fresh for the day this rider switches to miles.
      unawaited(_askUkFuel(prefs, country));
      return false;
    }
    final code = await country()
        .timeout(const Duration(seconds: 2), onTimeout: () => null);
    if (code == null) return imperial ?? false;
    if (imperial == null) {
      imperial = code == 'US' || code == 'GB';
      await prefs.setBool(kMaintenanceImperialPrefKey, imperial);
    }
    await _saveUkFuel(prefs, code);
  } catch (e, st) {
    reportNonFatal(e, st, reason: 'Units: first choice failed');
  }
  return imperial ?? false;
}

Future<void> _askUkFuel(
    SharedPreferences prefs, Future<String?> Function() country) async {
  try {
    final code = await country();
    if (code != null) await _saveUkFuel(prefs, code);
  } catch (e, st) {
    reportNonFatal(e, st, reason: 'Units: UK check failed');
  }
}

/// For code that runs without [loadUnitChoice], like a widget refresh.
void readUkFuel(SharedPreferences prefs) =>
    FuelUnits.uk = prefs.getBool(_ukFuelPrefKey) ?? false;

Future<void> _saveUkFuel(SharedPreferences prefs, String code) async {
  FuelUnits.uk = code == 'GB';
  await prefs.setBool(_ukFuelPrefKey, FuelUnits.uk);
}

Future<bool> _hasData() async {
  final db = await DatabaseHelper.instance.database;
  return Sqflite.firstIntValue(await db.rawQuery(
          'SELECT EXISTS(SELECT 1 FROM bikes) OR EXISTS(SELECT 1 FROM rides)')) ==
      1;
}
