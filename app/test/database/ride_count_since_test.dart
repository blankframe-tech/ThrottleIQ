import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/database/daos/ride_dao.dart';
import 'package:throttleiq/core/database/database_helper.dart';

void main() {
  sqfliteFfiInit();

  group('RideDao.countFinishedSince', () {
    late Database db;
    late RideDao dao;

    setUp(() async {
      databaseFactory = databaseFactoryFfi;
      db = await databaseFactory.openDatabase(inMemoryDatabasePath);
      await DatabaseHelper.instance.createSchemaForTesting(db);
      DatabaseHelper.overrideDatabaseForTesting(db);
      dao = RideDao();

      for (final uid in ['uA', 'uB']) {
        await db.insert('bikes', {
          'id': 'bike-$uid',
          'user_id': uid,
          'brand': 'Honda',
          'model': 'CG 125',
          'cc': 125,
          'created_at': '2026-10-01T00:00:00.000Z',
        });
      }
    });

    tearDown(() async {
      DatabaseHelper.overrideDatabaseForTesting(null);
      await db.close();
    });

    Future<void> insertRide({
      required String id,
      required String userId,
      required String status,
      required DateTime startTime,
    }) async {
      await db.insert('rides', {
        'id': id,
        'user_id': userId,
        'bike_id': 'bike-$userId',
        'status': status,
        'start_time': startTime.toUtc().toIso8601String(),
        'created_at': startTime.toUtc().toIso8601String(),
      });
    }

    test('counts completed and crash rides at or after from for that user only',
        () async {
      final from = DateTime.utc(2026, 12, 10, 12, 0);

      // User A: 2 completed after, 1 crash after (included), 1 completed before,
      // 1 pending after (both excluded).
      await insertRide(
        id: 'a-comp-exact',
        userId: 'uA',
        status: 'completed',
        startTime: from,
      );
      await insertRide(
        id: 'a-comp-after',
        userId: 'uA',
        status: 'completed',
        startTime: from.add(const Duration(hours: 2)),
      );
      await insertRide(
        id: 'a-crash-after',
        userId: 'uA',
        status: 'crash',
        startTime: from.add(const Duration(days: 1)),
      );
      await insertRide(
        id: 'a-comp-before',
        userId: 'uA',
        status: 'completed',
        startTime: from.subtract(const Duration(seconds: 1)),
      );
      await insertRide(
        id: 'a-pending-after',
        userId: 'uA',
        status: 'pending',
        startTime: from.add(const Duration(days: 2)),
      );

      // User B: 1 completed after (must not count for user A).
      await insertRide(
        id: 'b-comp-after',
        userId: 'uB',
        status: 'completed',
        startTime: from.add(const Duration(hours: 1)),
      );

      expect(await dao.countFinishedSince('uA', from), 3);
      expect(await dao.countFinishedSince('uB', from), 1);
      expect(await dao.countFinishedSince('uC', from), 0);
    });
  });
}
