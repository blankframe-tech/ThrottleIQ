import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/database/database_helper.dart';

/// Schema v34: left/right lean peaks, NULL on rides recorded before it.
void main() {
  sqfliteFfiInit();

  test('33 → 34 adds nullable columns and can run twice', () async {
    databaseFactory = databaseFactoryFfi;
    final db = await databaseFactory.openDatabase(inMemoryDatabasePath);
    addTearDown(db.close);
    await db.execute('CREATE TABLE rides (id TEXT PRIMARY KEY)');
    await db.insert('rides', {'id': 'old'});

    await DatabaseHelper.instance.upgradeSchemaForTesting(db, 33, 34);
    await DatabaseHelper.instance.upgradeSchemaForTesting(db, 33, 34);

    final row = (await db.query('rides')).single;
    expect(row, {
      'id': 'old',
      'max_lean_left_deg': null,
      'max_lean_right_deg': null,
    });
  });
}
