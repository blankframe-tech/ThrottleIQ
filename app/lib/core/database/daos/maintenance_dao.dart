import 'dart:io';

import 'package:sqflite/sqflite.dart';
import '../../../features/maintenance/data/services/receipt_backup_service.dart';
import '../../cloud/outbox_service.dart';
import '../database_helper.dart';
import 'outbox_dao.dart';

class MaintenanceDao {
  MaintenanceDao({
    Future<void> Function(String receiptId)? onReceiptOrphaned,
  }) : _onReceiptOrphaned = onReceiptOrphaned;

  final Future<void> Function(String receiptId)? _onReceiptOrphaned;
  Future<void> insert(Map<String, dynamic> log) async {
    final db = await DatabaseHelper.instance.database;
    await db.insert('maintenance_logs', log,
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  /// Inserts every row of one visit atomically, so a visit is never left
  /// half-logged.
  Future<void> insertAll(List<Map<String, dynamic>> logs) async {
    if (logs.isEmpty) return;
    final db = await DatabaseHelper.instance.database;
    await db.transaction((txn) async {
      for (final log in logs) {
        await txn.insert('maintenance_logs', log,
            conflictAlgorithm: ConflictAlgorithm.replace);
      }
    });
  }

  Future<List<Map<String, dynamic>>> getForBike(String bikeId) async {
    final db = await DatabaseHelper.instance.database;
    return db.query('maintenance_logs',
        where: 'bike_id = ?', whereArgs: [bikeId], orderBy: 'date DESC');
  }

  /// Plain local delete with no tombstone. Only safe for rows that never
  /// reached the cloud; use [deleteWithTombstone] for anything the rider
  /// deletes (§94.2).
  Future<void> delete(String id, {String? userId}) async {
    final db = await DatabaseHelper.instance.database;
    final refs = await _receiptRefs(db, [id]);
    await db.delete('maintenance_logs', where: 'id = ?', whereArgs: [id]);
    await _cleanupOrphanReceipts(db, refs, userId: userId);
  }

  /// Deletes logs locally AND records tombstones, in one transaction
  /// (§94.2). Any queued upload of them is dropped too, so the outbox can't
  /// re-create a log in Firestore after its remote delete. SyncManager
  /// deletes the remote copies and marks the tombstones synced.
  ///
  /// [deletedElsewhereAt] applies a deletion made on another phone at that
  /// time. Receipts are left alone then: that phone already removed the ones
  /// nothing uses, and a log pulled later may still point at this one.
  Future<void> deleteWithTombstone(List<String> ids,
      {String? userId, String? deletedElsewhereAt}) async {
    if (ids.isEmpty) return;
    final db = await DatabaseHelper.instance.database;
    final now = deletedElsewhereAt ?? DateTime.now().toIso8601String();
    final refs = await _receiptRefs(db, ids);
    await db.transaction((txn) async {
      for (final id in ids) {
        await txn.delete('maintenance_logs', where: 'id = ?', whereArgs: [id]);
        await txn
            .delete('outbox', where: 'id = ?', whereArgs: ['maintenance:$id']);
        await txn.insert(
          'deleted_maintenance_logs',
          {'id': id, 'user_id': userId, 'deleted_at': now, 'synced': 0},
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
    if (deletedElsewhereAt != null) return;
    await _cleanupOrphanReceipts(db, refs, userId: userId);
  }

  Future<bool> hasReceiptReference(String receiptId) async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query('maintenance_logs',
        columns: ['id'],
        where: 'receipt_id = ?',
        whereArgs: [receiptId],
        limit: 1);
    return rows.isNotEmpty;
  }

  Future<({Set<String> paths, Set<String> receiptIds})> _receiptRefs(
      Database db, List<String> ids) async {
    final placeholders = List.filled(ids.length, '?').join(',');
    final rows = await db.query('maintenance_logs',
        columns: ['receipt_path', 'receipt_id'],
        where: 'id IN ($placeholders) '
            'AND (receipt_path IS NOT NULL OR receipt_id IS NOT NULL)',
        whereArgs: ids);
    return (
      paths: {
        for (final r in rows)
          if (r['receipt_path'] is String) r['receipt_path'] as String,
      },
      receiptIds: {
        for (final r in rows)
          if (r['receipt_id'] is String) r['receipt_id'] as String,
      },
    );
  }

  Future<void> _cleanupOrphanReceipts(
    Database db,
    ({Set<String> paths, Set<String> receiptIds}) refs, {
    String? userId,
  }) async {
    await _deleteOrphanReceipts(db, refs.paths);
    if (refs.receiptIds.isEmpty) return;

    final hasOutbox = (await db.rawQuery(
            "SELECT 1 FROM sqlite_master WHERE type='table' AND name='outbox'"))
        .isNotEmpty;

    for (final receiptId in refs.receiptIds) {
      final stillUsed = await db.query('maintenance_logs',
          columns: ['id'],
          where: 'receipt_id = ?',
          whereArgs: [receiptId],
          limit: 1);
      if (stillUsed.isNotEmpty) continue;

      await ReceiptBackupService.deleteLocalCache(receiptId);
      if (hasOutbox) {
        await db.delete('outbox',
            where: 'id = ?', whereArgs: ['receipt:$receiptId']);
      }
      if (_onReceiptOrphaned != null) {
        await _onReceiptOrphaned(receiptId);
      } else if (userId != null && hasOutbox) {
        await OutboxDao().enqueue(
          id: 'receipt-delete:$receiptId',
          kind: OutboxKind.receiptDelete,
          payload: {'uid': userId, 'receiptId': receiptId},
        );
      }
    }
  }

  /// Deletes receipt photos no remaining log points at (issue #41). A visit's
  /// items share one receipt, so deleting one item keeps it. A missing file
  /// is fine: the photo may already be gone.
  Future<void> _deleteOrphanReceipts(Database db, Set<String> paths) async {
    for (final path in paths) {
      if (path.startsWith('http://') || path.startsWith('https://')) continue;
      final stillUsed = await db.query('maintenance_logs',
          columns: ['id'],
          where: 'receipt_path = ?',
          whereArgs: [path],
          limit: 1);
      if (stillUsed.isNotEmpty) continue;
      try {
        await File(path).delete();
      } on FileSystemException {
        // Already gone, or not ours to delete: the log row is what matters.
      }
    }
  }

  /// Log ids this device has deleted. Downloads and outbox deliveries skip
  /// these.
  Future<Set<String>> deletedIds() async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query('deleted_maintenance_logs', columns: ['id']);
    return rows.map((r) => r['id'] as String).toSet();
  }

  Future<bool> isDeleted(String id) async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query('deleted_maintenance_logs',
        columns: ['id'], where: 'id = ?', whereArgs: [id], limit: 1);
    return rows.isNotEmpty;
  }

  /// [userId]'s log tombstones whose remote copy still needs deleting.
  /// Unowned rows are included: they can only have come from this device.
  Future<List<String>> pendingRemoteDeletions(String userId) async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query('deleted_maintenance_logs',
        columns: ['id'],
        where: 'synced = 0 AND (user_id = ? OR user_id IS NULL)',
        whereArgs: [userId]);
    return rows.map((r) => r['id'] as String).toList();
  }

  Future<void> markDeletionSynced(String id) async {
    final db = await DatabaseHelper.instance.database;
    await db.update('deleted_maintenance_logs', {'synced': 1},
        where: 'id = ?', whereArgs: [id]);
  }

  Future<void> markSynced(String id) async {
    final db = await DatabaseHelper.instance.database;
    await db.update('maintenance_logs', {'synced': 1},
        where: 'id = ?', whereArgs: [id]);
  }

  Future<void> deleteForBike(String bikeId) async {
    final db = await DatabaseHelper.instance.database;
    await db
        .delete('maintenance_logs', where: 'bike_id = ?', whereArgs: [bikeId]);
  }
}
