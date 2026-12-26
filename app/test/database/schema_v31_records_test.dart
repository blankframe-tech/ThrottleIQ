@Timeout(Duration(seconds: 20))
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/cloud/cloud_repository.dart';
import 'package:throttleiq/core/database/database_helper.dart';
import 'package:throttleiq/features/garage/data/models/bike_model.dart';

/// Schema v31 (§95.12 + §95.5): `bikes.odometer_at_add_km` backfilled once from
/// `odometer_km - SUM(credits)`, plus `maintenance_logs.receipt_id`.
void main() {
  sqfliteFfiInit();

  late Database db;
  setUp(() async {
    databaseFactory = databaseFactoryFfi;
    db = await databaseFactory.openDatabase(inMemoryDatabasePath);
    await db.execute('PRAGMA foreign_keys = ON');
  });

  tearDown(() async {
    DatabaseHelper.overrideDatabaseForTesting(null);
    await db.close();
  });

  Future<void> seedV30() async {
    await db.execute('''
      CREATE TABLE bikes (
        id TEXT PRIMARY KEY, user_id TEXT NOT NULL,
        brand TEXT NOT NULL, model TEXT NOT NULL,
        is_active INTEGER NOT NULL DEFAULT 0,
        total_distance_m REAL NOT NULL DEFAULT 0,
        ride_count INTEGER NOT NULL DEFAULT 0,
        odometer_km REAL,
        archived INTEGER NOT NULL DEFAULT 0,
        synced INTEGER NOT NULL DEFAULT 1,
        created_at TEXT NOT NULL,
        updated_at TEXT,
        hibernated_at TEXT,
        hibernation_periods TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE maintenance_logs (
        id TEXT PRIMARY KEY, bike_id TEXT NOT NULL,
        service_type TEXT NOT NULL, date TEXT NOT NULL,
        odometer_km REAL NOT NULL, synced INTEGER NOT NULL DEFAULT 1,
        created_at TEXT NOT NULL, updated_at TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE detection_odometer_credits (
        detection_id TEXT PRIMARY KEY,
        bike_id TEXT NOT NULL,
        distance_m REAL NOT NULL,
        credited_at TEXT NOT NULL,
        trip_end TEXT NOT NULL
      )
    ''');
    await db.insert('bikes', {
      'id': 'credited',
      'user_id': 'u',
      'brand': 'Bajaj',
      'model': 'Pulsar 150',
      'odometer_km': 900.0,
      'synced': 1,
      'created_at': '2026-01-01T00:00:00.000Z',
      'updated_at': '2026-01-01T00:00:00.000Z',
    });
    await db.insert('bikes', {
      'id': 'blank',
      'user_id': 'u',
      'brand': 'Honda',
      'model': 'Hornet',
      'odometer_km': null,
      'synced': 1,
      'created_at': '2026-01-01T00:00:00.000Z',
      'updated_at': '2026-01-01T00:00:00.000Z',
    });
    await db.insert('bikes', {
      'id': 'overcredited',
      'user_id': 'u',
      'brand': 'Yamaha',
      'model': 'FZ',
      'odometer_km': 50.0,
      'synced': 1,
      'created_at': '2026-01-01T00:00:00.000Z',
      'updated_at': '2026-01-01T00:00:00.000Z',
    });
    await db.insert('detection_odometer_credits', {
      'detection_id': 'd1',
      'bike_id': 'credited',
      'distance_m': 500000.0,
      'credited_at': '2026-01-02T00:00:00.000Z',
      'trip_end': '2026-01-02T00:00:00.000Z',
    });
    await db.insert('detection_odometer_credits', {
      'detection_id': 'd2',
      'bike_id': 'credited',
      'distance_m': 300000.0,
      'credited_at': '2026-01-03T00:00:00.000Z',
      'trip_end': '2026-01-03T00:00:00.000Z',
    });
    await db.insert('detection_odometer_credits', {
      'detection_id': 'd3',
      'bike_id': 'overcredited',
      'distance_m': 100000.0,
      'credited_at': '2026-01-03T00:00:00.000Z',
      'trip_end': '2026-01-03T00:00:00.000Z',
    });
  }

  test(
    'v30 → v31 backfills odometer_at_add_km once and adds receipt_id',
    () async {
      await seedV30();
      // The v28 trigger every real v30 database has.
      const stamp = '''
        CREATE TRIGGER bikes_touch_updated_at AFTER UPDATE ON bikes
        WHEN NEW.synced = 0 AND NEW.updated_at IS OLD.updated_at
        BEGIN
          UPDATE bikes SET updated_at = 'now' WHERE id = NEW.id;
        END
      ''';
      await db.execute(stamp);
      await DatabaseHelper.instance.upgradeSchemaForTesting(db, 30, 31);

      final byId = {
        for (final r in await db.query('bikes')) r['id'] as String: r,
      };
      expect(byId['credited']!['odometer_at_add_km'], closeTo(100.0, 1e-9));
      expect(byId['blank']!['odometer_at_add_km'], 0.0);
      expect(byId['overcredited']!['odometer_at_add_km'], 0.0);
      expect(byId['credited']!['synced'], 0);
      // Not a rider's edit: an idle phone must not beat newer cloud copies.
      expect(byId['credited']!['updated_at'], '2026-01-01T00:00:00.000Z');
      // A real edit afterwards is stamped again.
      await db.update('bikes', {'brand': 'KTM', 'synced': 0},
          where: "id = 'blank'");
      expect(
          (await db.query('bikes', where: "id = 'blank'")).single['updated_at'],
          isNot('2026-01-01T00:00:00.000Z'));

      // Re-running migration does not overwrite already-backfilled values.
      await db.update(
        'bikes',
        {'odometer_at_add_km': 42.0, 'synced': 1},
        where: 'id = ?',
        whereArgs: ['credited'],
      );
      await DatabaseHelper.instance.upgradeSchemaForTesting(db, 30, 31);
      final rerun = (await db.query(
        'bikes',
        where: 'id = ?',
        whereArgs: ['credited'],
      ))
          .single;
      expect(rerun['odometer_at_add_km'], 42.0);
      expect(rerun['synced'], 1);

      final logCols = (await db.rawQuery(
        'PRAGMA table_info(maintenance_logs)',
      ))
          .map((r) => r['name'])
          .toSet();
      expect(logCols, contains('receipt_id'));
    },
  );

  test(
    'BikeModel round-trips odometerAtAddKm and bikePayload handles null',
    () async {
      await DatabaseHelper.instance.createSchemaForTesting(db);
      await db.insert('bikes', {
        'id': 'b1',
        'user_id': 'u',
        'brand': 'Bajaj',
        'model': 'Pulsar',
        'is_active': 1,
        'total_distance_m': 0.0,
        'ride_count': 0,
        'odometer_km': 500.0,
        'odometer_at_add_km': 120.0,
        'created_at': '2026-01-01T00:00:00.000Z',
      });
      final row = (await db.query('bikes')).single;
      final entity = BikeModel.fromMap(row);
      expect(entity.odometerAtAddKm, 120.0);
      expect(
        CloudRepository.bikePayload(BikeModel.toMap(entity)),
        containsPair('odometer_at_add_km', 120.0),
      );
      expect(
        CloudRepository.bikePayload({'id': 'old', 'odometer_at_add_km': null}),
        isNot(contains('odometer_at_add_km')),
      );
    },
  );
}
