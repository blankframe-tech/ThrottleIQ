import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/database/database_helper.dart';
import 'package:throttleiq/core/services/unit_choice.dart';
import 'package:throttleiq/features/maintenance/domain/calculators/fuel_units.dart';

const _key = 'maintenance_imperial_units';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  tearDown(() => FuelUnits.uk = false);

  Future<String?> us() async => 'US';

  Future<bool> start(String? country, {bool hasData = false}) => loadUnitChoice(
      country: () async => country, hasData: () async => hasData);

  test('a new install starts on miles in the US and GB only', () async {
    for (final (country, miles) in [
      ('US', true),
      ('GB', true),
      ('BD', false),
      ('IN', false),
    ]) {
      SharedPreferences.setMockInitialValues({});
      expect(await start(country), miles, reason: country);
      expect(FuelUnits.uk, country == 'GB', reason: country);
    }
  });

  test('a trip does not flip the first choice, or the gallon', () async {
    expect(await start('GB'), isTrue);
    expect(await start('BD'), isTrue);
    expect(FuelUnits.uk, isTrue);

    SharedPreferences.setMockInitialValues({});
    expect(await start('BD'), isFalse);
    expect(await start('US'), isFalse);
  });

  test('an install with data that never chose keeps km, for good', () async {
    expect(await start('US', hasData: true), isFalse);
    expect(await start('US'), isFalse);
  });

  test("the rider's own choice wins; the UK gallon still applies", () async {
    SharedPreferences.setMockInitialValues({_key: true});
    expect(await start('GB', hasData: true), isTrue);
    expect(FuelUnits.uk, isTrue);

    SharedPreferences.setMockInitialValues({_key: false});
    expect(await start('US'), isFalse);
  });

  test('a km rider now in the UK gets the UK gallon on switching', () async {
    expect(await start('BD'), isFalse);
    expect(await start('GB'), isFalse);
    await pumpEventQueue();
    expect(FuelUnits.uk, isTrue);
  });

  test('an unknown country is km for now and asked again', () async {
    expect(await start(null), isFalse);
    expect((await SharedPreferences.getInstance()).containsKey(_key), isFalse);
    expect(await start('US'), isTrue);
  });

  test('a failing check is km and saves nothing', () async {
    expect(
        await loadUnitChoice(
            country: us, hasData: () => throw StateError('db')),
        isFalse);
    expect(await start('US'), isTrue);
  });

  test('a bike in the database counts as data', () async {
    databaseFactory = databaseFactoryFfi;
    final db = await databaseFactory.openDatabase(inMemoryDatabasePath,
        options: OpenDatabaseOptions(singleInstance: false));
    await DatabaseHelper.instance.createSchemaForTesting(db);
    DatabaseHelper.overrideDatabaseForTesting(db);
    addTearDown(() => DatabaseHelper.overrideDatabaseForTesting(null));

    expect(await loadUnitChoice(country: us), isTrue);

    SharedPreferences.setMockInitialValues({});
    await db.insert('bikes', {
      'id': 'b1',
      'user_id': 'u1',
      'brand': 'Honda',
      'model': 'CB',
      'created_at': DateTime(2026).toIso8601String(),
    });
    expect(await loadUnitChoice(country: us), isFalse);
  });
}
