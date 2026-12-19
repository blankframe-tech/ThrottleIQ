import 'package:sqflite/sqflite.dart';
import '../database_helper.dart';

/// Bike notes and to-dos (schema v33). Deleting sets `deleted = 1` (a
/// tombstone that syncs, so another device's copy can't bring the note
/// back); readers never see deleted rows. Every write stamps `updated_at`
/// (UTC) for last-writer-wins sync.
class BikeNotesDao {
  static String _now() => DateTime.now().toUtc().toIso8601String();

  /// Inserts or replaces [note] (a full row), marking it unsynced.
  Future<void> upsert(Map<String, dynamic> note) async {
    final db = await DatabaseHelper.instance.database;
    await db.insert(
      'bike_notes',
      {...note, 'synced': 0, 'deleted': 0, 'updated_at': _now()},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// One bike's live notes: pinned first, then newest.
  Future<List<Map<String, dynamic>>> getForBike(String bikeId) async {
    final db = await DatabaseHelper.instance.database;
    return db.query('bike_notes',
        where: 'bike_id = ? AND deleted = 0',
        whereArgs: [bikeId],
        orderBy: 'pinned DESC, created_at DESC');
  }

  Future<void> delete(String id) async {
    final db = await DatabaseHelper.instance.database;
    await db.update(
        'bike_notes', {'deleted': 1, 'synced': 0, 'updated_at': _now()},
        where: 'id = ?', whereArgs: [id]);
  }

  /// [userId]'s rows (deleted ones too) still waiting to upload.
  Future<List<Map<String, dynamic>>> unsyncedForUser(String userId) async {
    final db = await DatabaseHelper.instance.database;
    return db.query('bike_notes',
        where: 'synced = 0 AND user_id = ?', whereArgs: [userId]);
  }
}
