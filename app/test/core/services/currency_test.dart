import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/database/database_helper.dart';
import 'package:throttleiq/core/services/currency.dart';

const _us = [Locale('en', 'US')];
const _bd = [Locale('en', 'US'), Locale('bn', 'BD')];

void main() {
  sqfliteFfiInit();
  late Database db;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    await DatabaseHelper.instance.createSchemaForTesting(db);
    DatabaseHelper.overrideDatabaseForTesting(db);
  });

  tearDown(() async {
    DatabaseHelper.overrideDatabaseForTesting(null);
    await db.close();
  });

  Future<String> load(String? country,
          {List<Locale> locales = _us, bool signedIn = false}) =>
      loadCurrency(
          country: () async => country,
          phoneLocales: locales,
          signedIn: () => signedIn);

  Future<void> addBike() => db.insert('bikes', {
        'id': 'b1',
        'user_id': 'u1',
        'brand': 'Yamaha',
        'model': 'FZ',
        'created_at': '2026-01-01T00:00:00.000',
      });

  final moneyRows = <String, (String, Map<String, Object?>)>{
    'a fill-up': (
      'fuel_logs',
      {
        'id': 'f1',
        'bike_id': 'b1',
        'filled_at': '2026-02-01',
        'odometer_km': 1000.0,
        'liters': 4.0,
        'total_cost': 500.0,
        'price_per_liter': 125.0,
        'created_at': '2026-02-01',
        'updated_at': '2026-02-01',
      }
    ),
    'a priced service': (
      'maintenance_logs',
      {
        'id': 'l1',
        'bike_id': 'b1',
        'service_type': 'oil',
        'date': '2026-02-01',
        'odometer_km': 1000.0,
        'cost': 650.0,
        'created_at': '2026-02-01',
      }
    ),
    'a priced note': (
      'bike_notes',
      {
        'id': 'n1',
        'user_id': 'u1',
        'bike_id': 'b1',
        'text': 'Horn',
        'cost': 300.0,
        'created_at': '2026-02-01',
        'updated_at': '2026-02-01',
      }
    ),
    'a fuel price': (
      'bike_running_costs',
      {'bike_id': 'b1', 'fuel_price_per_litre': 130.0}
    ),
  };

  for (final MapEntry(:key, value: (table, row)) in moneyRows.entries) {
    test('$key keeps taka, wherever the phone is', () async {
      await addBike();
      await db.insert(table, row);
      expect(await load('PH'), 'BDT');
    });
  }

  test('a new install takes the country\'s currency, for good', () async {
    expect(await load('PH', locales: _bd), 'PHP');
    expect(await savedCurrency(), 'PHP');
    // A trip, or amounts that arrive from the cloud, change nothing.
    await addBike();
    await db.insert(moneyRows['a fill-up']!.$1, moneyRows['a fill-up']!.$2);
    expect(await load('IN'), 'PHP');
  });

  test('unknown country is taka', () async {
    expect(await load(null), 'BDT');
    // Not saved, so the next start can still find the country.
    expect(await load('PH'), 'PHP');
  });

  test('an app in use without amounts follows the country', () async {
    await addBike();
    expect(await load('PH'), 'PHP');
  });

  test('a travelling Bangladeshi rider without amounts keeps taka', () async {
    await addBike();
    expect(await load('IN', locales: _bd), 'BDT');
  });

  test('so does one who is only signed in', () async {
    expect(await load('IN', locales: _bd, signedIn: true), 'BDT');
  });

  test('a failed read shows taka and saves nothing', () async {
    await db.execute('DROP TABLE fuel_logs');
    expect(await load('PH'), 'BDT');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(kCurrencyPrefKey), isNull);
  });

  test('the rider can change it', () async {
    final n = CurrencyNotifier('BDT');
    await n.set('EUR');
    expect(n.state, 'EUR');
    expect(await load('BD'), 'EUR');
  });
}
