@Timeout(Duration(seconds: 20))
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/database/daos/ride_point_dao.dart';
import 'package:throttleiq/core/database/database_helper.dart';

void main() {
  sqfliteFfiInit();
  late Database db;

  setUp(() async {
    databaseFactory = databaseFactoryFfi;
    db = await databaseFactory.openDatabase(inMemoryDatabasePath);
    await DatabaseHelper.instance.createSchemaForTesting(db);
    DatabaseHelper.overrideDatabaseForTesting(db);
  });

  tearDown(() async {
    DatabaseHelper.overrideDatabaseForTesting(null);
    await db.close();
  });

  test('getLatLngForRide returns only lat/lng, in time order', () async {
    final dao = RidePointDao();
    Map<String, Object?> p(String rideId, int sec, double lat) => {
          'ride_id': rideId,
          'timestamp': DateTime(2026, 1, 1, 10, 0, sec).toIso8601String(),
          'lat': lat,
          'lng': 90.0,
          'speed_ms': 5.0,
        };
    await db.insert('ride_points', p('r1', 2, 23.2));
    await db.insert('ride_points', p('r1', 1, 23.1));
    await db.insert('ride_points', p('other', 0, 1.0));

    final rows = await dao.getLatLngForRide('r1');
    expect(rows.map((r) => r['lat']), [23.1, 23.2]);
    expect(rows.first.keys.toSet(), {'lat', 'lng'});
  });

  // Desktop SQLite allows far more bound variables than the 999 of Android 11
  // and older, so this counts them rather than waiting for a throw.
  test('deleteAfter drops a long tail without a bound variable per fix',
      () async {
    final spy = _ArgSpy(db);
    DatabaseHelper.overrideDatabaseForTesting(spy);
    final t0 = DateTime.utc(2026, 1, 1, 10);
    final batch = db.batch();
    for (var s = 0; s < 1500; s++) {
      batch.insert('ride_points', {
        'ride_id': 'r1',
        'timestamp': t0.add(Duration(seconds: s)).toIso8601String(),
        'lat': 23.0,
        'lng': 90.0,
        'speed_ms': 5.0,
      });
    }
    await batch.commit(noResult: true);

    final dao = RidePointDao();
    await dao.deleteAfter('r1', t0.add(const Duration(seconds: 99)));

    expect(await dao.getForRide('r1'), hasLength(100));
    expect(spy.deleteArgs, lessThanOrEqualTo(999));
  });
}

class _ArgSpy extends Fake implements Database {
  _ArgSpy(this._db);
  final Database _db;
  int? deleteArgs;

  @override
  Future<List<Map<String, Object?>>> query(String table,
          {bool? distinct,
          List<String>? columns,
          String? where,
          List<Object?>? whereArgs,
          String? groupBy,
          String? having,
          String? orderBy,
          int? limit,
          int? offset}) =>
      _db.query(table,
          columns: columns,
          where: where,
          whereArgs: whereArgs,
          orderBy: orderBy);

  @override
  Future<int> delete(String table, {String? where, List<Object?>? whereArgs}) {
    deleteArgs = whereArgs?.length ?? 0;
    return _db.delete(table, where: where, whereArgs: whereArgs);
  }
}
