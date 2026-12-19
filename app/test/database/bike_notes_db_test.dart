@Timeout(Duration(seconds: 30))
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/cloud/cloud_repository.dart';
import 'package:throttleiq/core/database/daos/bike_dao.dart';
import 'package:throttleiq/core/database/daos/bike_notes_dao.dart';
import 'package:throttleiq/core/database/database_helper.dart';
import 'package:throttleiq/features/maintenance/domain/entities/bike_note.dart';

/// Bike notes (schema v33) against a real in-memory SQLite.
void main() {
  sqfliteFfiInit();
  late Database db;
  final dao = BikeNotesDao();

  Map<String, dynamic> row(String id, String bikeId,
          {String kind = 'note', double? cost, int pinned = 0}) =>
      {
        'id': id,
        'user_id': 'alice',
        'bike_id': bikeId,
        'kind': kind,
        'text': 'Check $id',
        'done': 0,
        'cost': cost,
        'pinned': pinned,
        'created_at': '2026-09-01T10:00:00.000Z',
      };

  Future<void> seedBike(String id) => db.insert('bikes', {
        'id': id,
        'user_id': 'alice',
        'brand': 'Yamaha',
        'model': 'FZ',
        'created_at': '2026-01-01T00:00:00.000',
      });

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

  test('schemaVersion is at least 33', () {
    expect(DatabaseHelper.schemaVersion, greaterThanOrEqualTo(33));
  });

  test('the v33 step creates the table on an older database', () async {
    final old = await databaseFactory.openDatabase(inMemoryDatabasePath,
        options: OpenDatabaseOptions(singleInstance: false));
    await DatabaseHelper.instance.upgradeSchemaForTesting(old, 32, 33);
    await old.insert('bike_notes', row('n1', 'b1')..['updated_at'] = 'x');
    expect(await old.query('bike_notes'), hasLength(1));
    await old.close();
  });

  test('round trip: upsert, read pinned first, edit keeps one row', () async {
    await seedBike('b1');
    await dao.upsert(row('n1', 'b1'));
    await dao.upsert(row('n2', 'b1', kind: 'todo', cost: 120, pinned: 1));
    await dao.upsert({...row('n1', 'b1'), 'text': 'edited'});

    final notes = (await dao.getForBike('b1')).map(BikeNote.fromMap).toList();
    expect(notes.map((n) => n.id), ['n2', 'n1']);
    expect(notes.last.text, 'edited');
    expect(notes.first.isTodo, isTrue);
    expect(notes.first.cost, 120);
    final stored = await db.query('bike_notes', where: "id = 'n1'");
    expect(stored.single['synced'], 0);
    expect(stored.single['updated_at'], isNotNull);
  });

  test('delete is a tombstone: hidden from readers, kept for sync', () async {
    await seedBike('b1');
    await dao.upsert(row('n1', 'b1'));
    await db.update('bike_notes', {'synced': 1});
    await dao.delete('n1');

    expect(await dao.getForBike('b1'), isEmpty);
    final pending = await dao.unsyncedForUser('alice');
    expect(pending.single['deleted'], 1);
    expect(await dao.unsyncedForUser('bob'), isEmpty);
  });

  test('a stale cloud copy does not resurrect a deleted note', () async {
    await seedBike('b1');
    await dao.upsert(row('n1', 'b1'));
    await dao.delete('n1');
    final local = (await db.query('bike_notes')).single;
    // The cloud still holds the pre-delete copy (older updated_at, deleted 0).
    final remote = {
      ...row('n1', 'b1'),
      'deleted': 0,
      'updated_at': '2020-01-01T00:00:00.000Z',
    };
    expect(CloudRepository.downloadReplacesLocal(remote, local), isFalse);
    // And a deleted cloud copy arrives as a deleted row.
    final pulled = CloudRepository.bikeNoteLocalRow({...remote, 'deleted': 1});
    expect(pulled['deleted'], 1);
    expect(pulled['synced'], 1);
  });

  test('archiving with delete-service-logs tombstones the bike notes',
      () async {
    await seedBike('b1');
    await seedBike('b2');
    await dao.upsert(row('n1', 'b1'));
    await dao.upsert(row('n2', 'b2'));
    await BikeDao().setArchived('b1', true, deleteServiceLogs: true);

    expect(await dao.getForBike('b1'), isEmpty);
    expect(await dao.getForBike('b2'), hasLength(1));
    expect((await dao.unsyncedForUser('alice')).map((r) => r['id']),
        containsAll(['n1', 'n2']));
    final n1 = await db.query('bike_notes', where: "id = 'n1'");
    expect(n1.single['deleted'], 1);
  });

  test('archiving without the option keeps notes', () async {
    await seedBike('b1');
    await dao.upsert(row('n1', 'b1'));
    await BikeDao().setArchived('b1', true);
    expect(await dao.getForBike('b1'), hasLength(1));
  });

  test('deleting a bike removes its notes', () async {
    await seedBike('b1');
    await dao.upsert(row('n1', 'b1'));
    await BikeDao().delete('b1');
    expect(await db.query('bike_notes'), isEmpty);
  });

  test('deleteUserData removes the rider\'s notes only', () async {
    await seedBike('b1');
    await dao.upsert(row('n1', 'b1'));
    await dao.upsert({...row('n2', 'b1'), 'user_id': 'bob'});
    await DatabaseHelper.instance.deleteUserData('alice');
    expect((await db.query('bike_notes')).single['id'], 'n2');
  });

  test('counted: only a costed note or a done costed to-do is spend', () {
    BikeNote n({required bool todo, bool done = false, double? cost}) =>
        BikeNote(
            id: 'x',
            bikeId: 'b',
            isTodo: todo,
            text: 't',
            done: done,
            cost: cost,
            createdAt: DateTime(2026));
    expect(n(todo: false, cost: 50).counted, isTrue);
    expect(n(todo: true, cost: 50).counted, isFalse);
    expect(n(todo: true, done: true, cost: 50).counted, isTrue);
    expect(n(todo: false).counted, isFalse);
  });

  test('spentAt: a done to-do counts when it was ticked, a note when written',
      () {
    final made = DateTime.utc(2025, 1, 1);
    final ticked = DateTime.utc(2026, 12, 19);
    final row = {
      'id': 'x',
      'bike_id': 'b',
      'text': 't',
      'done': 1,
      'cost': 500.0,
      'created_at': made.toIso8601String(),
      'updated_at': ticked.toIso8601String(),
    };
    expect(BikeNote.fromMap({...row, 'kind': 'todo'}).spentAt, ticked);
    expect(BikeNote.fromMap({...row, 'kind': 'note'}).spentAt, made);
    expect(
      BikeNote.fromMap({...row, 'kind': 'todo', 'updated_at': null}).spentAt,
      made,
    );
  });
}
