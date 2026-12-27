import 'package:cloud_firestore/cloud_firestore.dart'
    show FieldValue, SetOptions;
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/cloud/cloud_repository.dart';
import 'package:throttleiq/core/cloud/firestore_quota.dart';
import 'package:throttleiq/core/cloud/outbox_service.dart';
import 'package:throttleiq/core/database/database_helper.dart';

/// Maintenance settings on two phones of one rider: two local databases, one
/// cloud.
void main() {
  sqfliteFfiInit();
  const doc = 'users/u1/private/maintenanceSettings_b1';

  late FakeFirebaseFirestore fs;
  late Database a, b;

  Future<Database> phone() async {
    final db = await databaseFactory.openDatabase(inMemoryDatabasePath,
        options: OpenDatabaseOptions(singleInstance: false));
    await DatabaseHelper.instance.createSchemaForTesting(db);
    await db.insert('bikes', {
      'id': 'b1',
      'user_id': 'u1',
      'brand': 'Yamaha',
      'model': 'FZ',
      'created_at': '2026-10-01T10:00:00.000',
    });
    return db;
  }

  Future<void> set(Database db, String type, double km) => db.insert(
      'bike_maintenance_configs',
      {'bike_id': 'b1', 'service_type': type, 'interval_km': km},
      conflictAlgorithm: ConflictAlgorithm.replace);

  Future<Map<Object?, Object?>> checks(Database db) async => {
        for (final r in await db.query('bike_maintenance_configs',
            orderBy: 'service_type'))
          r['service_type']: r['interval_km']
      };

  Future<void> upload(Database db) async {
    DatabaseHelper.overrideDatabaseForTesting(db);
    final outbox = OutboxService(
        firestore: fs, currentUid: () => 'u1', quota: FirestoreQuota());
    await outbox.enqueueMaintenanceSettings(
        uid: 'u1', bikeId: 'b1', attemptNow: false);
    await outbox.drain();
    outbox.dispose();
  }

  Future<bool> download(Database db) async {
    DatabaseHelper.overrideDatabaseForTesting(db);
    return (await CloudRepository.withFirestore(fs)
            .downloadChangedMaintenanceSettings('u1'))
        .pulledAny;
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    databaseFactory = databaseFactoryFfi;
    fs = FakeFirebaseFirestore();
    a = await phone();
    b = await phone();
    // Both agree on two checks.
    await set(a, 'chainLube', 500);
    await set(a, 'oilChange', 3000);
    await upload(a);
    await download(b);
  });

  tearDown(() async {
    DatabaseHelper.overrideDatabaseForTesting(null);
    await a.close();
    await b.close();
  });

  test('a change reaches the other phone, and one back again', () async {
    await set(a, 'oilChange', 2500);
    await upload(a);
    expect(await download(b), isTrue);
    expect(await checks(b), {'chainLube': 500.0, 'oilChange': 2500.0});

    await set(b, 'oilChange', 4000);
    await upload(b);
    expect(await download(a), isTrue);
    expect(await checks(a), {'chainLube': 500.0, 'oilChange': 4000.0});
    expect(await download(a), isFalse);
  });

  test('different checks changed on each phone both survive', () async {
    await set(a, 'oilChange', 2500);
    await set(b, 'chainLube', 700);
    await upload(a);
    await upload(b);
    await download(a);
    await download(b);
    const both = {'chainLube': 700.0, 'oilChange': 2500.0};
    expect(await checks(a), both);
    expect(await checks(b), both);
  });

  test('a removed check goes on the other phone and stays gone', () async {
    await a.delete('bike_maintenance_configs',
        where: "service_type = 'chainLube'");
    await upload(a);
    await set(b, 'oilChange', 2500);
    await upload(b);
    await download(a);
    await download(b);
    expect(await checks(a), {'oilChange': 2500.0});
    expect(await checks(b), {'oilChange': 2500.0});
  });

  test('a change not uploaded yet is not undone by a download', () async {
    await set(b, 'oilChange', 4000);
    await upload(a);
    await download(b);
    expect((await checks(b))['oilChange'], 4000.0);
    await upload(b);
    await download(a);
    expect((await checks(a))['oilChange'], 4000.0);
  });

  test('paperwork, fuel price and an emptied oil grade follow too', () async {
    await a.insert('bike_paperwork', {
      'bike_id': 'b1',
      'kind': 'insurance',
      'expires_on': '2027-01-01',
    });
    await a.insert(
        'bike_running_costs', {'bike_id': 'b1', 'fuel_price_per_litre': 125.0});
    await a.insert('bike_maintenance_profiles', {
      'bike_id': 'b1',
      'template_id': 'commuter',
      'oil_grade': '10W-40',
      'onboarded_at': '2026-10-01',
    });
    await upload(a);
    await download(b);
    expect((await b.query('bike_paperwork')).single['kind'], 'insurance');
    expect((await b.query('bike_running_costs')).single['fuel_price_per_litre'],
        125.0);

    await b.update('bike_maintenance_profiles', {'oil_grade': null});
    await b.delete('bike_paperwork');
    await upload(b);
    await download(a);
    expect(
        (await a.query('bike_maintenance_profiles')).single['oil_grade'], null);
    expect(await a.query('bike_paperwork'), isEmpty);
  });

  test("an older build's upload doesn't overwrite this phone", () async {
    await set(a, 'oilChange', 2500);
    await upload(a);
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    await fs.doc(doc).set({
      'configs': [
        {'service_type': 'oilChange', 'interval_km': 3000, 'is_enabled': 1},
      ],
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
    expect(await download(a), isFalse);
    expect(await checks(a), {'chainLube': 500.0, 'oilChange': 2500.0});
  });

  test('a cloud row this build cannot read is left alone', () async {
    final data = (await fs.doc(doc).get()).data()!;
    await fs.doc(doc).set({
      ...data,
      'configs': [
        {'service_type': 'chainLube', 'interval_km': 'soon', 'new': 1},
        {'service_type': 'other', 'interval_km': 'soon'},
      ],
    });
    await download(a);
    expect(await checks(a), {'chainLube': 500.0});
    await upload(a);
    final rows = (await fs.doc(doc).get()).data()!['configs'] as List;
    expect(rows.map((r) => (r as Map)['service_type']), ['chainLube', 'other']);
  });

  test('the v36 step creates the table on an older database', () async {
    final old = await databaseFactory.openDatabase(inMemoryDatabasePath,
        options: OpenDatabaseOptions(singleInstance: false));
    await DatabaseHelper.instance.upgradeSchemaForTesting(old, 35, 36);
    expect(await old.query('maintenance_settings_base'), isEmpty);
    await old.close();
  });
}
