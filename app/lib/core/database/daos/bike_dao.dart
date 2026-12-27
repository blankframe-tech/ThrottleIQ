import 'dart:convert';

import 'package:sqflite/sqflite.dart';
import '../../../features/garage/domain/hibernation.dart';
import '../../cloud/outbox_service.dart';
import '../database_helper.dart';

class BikeDao {
  Future<void> insert(Map<String, dynamic> bike) async {
    final db = await DatabaseHelper.instance.database;
    await db.insert('bikes', bike,
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  /// The rider's bikes. Archived and hibernated bikes are left out — the
  /// garage, every bike picker, reminders and the home widget want only bikes
  /// the rider still rides. [includeArchived] returns every bike (stats want
  /// every bike their rides point at); [includeHibernated] adds only the
  /// hibernated ones.
  Future<List<Map<String, dynamic>>> getAllForUser(
    String userId, {
    bool includeArchived = false,
    bool includeHibernated = false,
  }) async {
    final db = await DatabaseHelper.instance.database;
    return db.query('bikes',
        where: includeArchived
            ? 'user_id = ?'
            : includeHibernated
                ? 'user_id = ? AND archived = 0'
                : 'user_id = ? AND $kRideableBike',
        whereArgs: [userId],
        orderBy: 'created_at DESC');
  }

  /// SQL condition for a bike that can be ridden, picked or nag: neither
  /// archived nor hibernated.
  static const kRideableBike = 'archived = 0 AND hibernated_at IS NULL';

  /// Puts a bike into hibernation or wakes it (#304). Nothing else on the bike
  /// or hanging off it changes. Hibernating the active bike hands "active" to
  /// the newest rideable bike, like [setArchived]; waking a bike makes it
  /// active when the rider has no active bike. Waking moves the nap into
  /// `hibernation_periods` so time-based intervals skip it.
  Future<void> setHibernated(String id, bool hibernated,
      {DateTime? now}) async {
    final at = (now ?? DateTime.now()).toIso8601String();
    final db = await DatabaseHelper.instance.database;
    await db.transaction((txn) async {
      final rows = await txn.query('bikes',
          columns: [
            'user_id',
            'is_active',
            'hibernated_at',
            'hibernation_periods'
          ],
          where: 'id = ?',
          whereArgs: [id]);
      if (rows.isEmpty) return;
      final row = rows.first;
      final userId = row['user_id'];
      if (hibernated) {
        if (row['hibernated_at'] != null) return;
        await txn.update(
            'bikes', {'hibernated_at': at, 'is_active': 0, 'synced': 0},
            where: 'id = ?', whereArgs: [id]);
        if (row['is_active'] == 1) {
          final next = await txn.query('bikes',
              columns: ['id'],
              where: 'user_id = ? AND $kRideableBike',
              whereArgs: [userId],
              orderBy: 'created_at DESC',
              limit: 1);
          if (next.isNotEmpty) {
            await txn.update('bikes', {'is_active': 1},
                where: 'id = ?', whereArgs: [next.first['id']]);
          }
        }
        return;
      }
      final from = DateTime.tryParse('${row['hibernated_at']}');
      if (from == null) return;
      final naps = [
        ...decodeNaps(row['hibernation_periods'] as String?),
        (from: from, to: DateTime.parse(at)),
      ];
      final hasActive = (await txn.query('bikes',
              columns: ['id'],
              where: 'user_id = ? AND is_active = 1',
              whereArgs: [userId],
              limit: 1))
          .isNotEmpty;
      await txn.update(
          'bikes',
          {
            'hibernated_at': null,
            'hibernation_periods': encodeNaps(naps),
            if (!hasActive) 'is_active': 1,
            'synced': 0,
          },
          where: 'id = ?',
          whereArgs: [id]);
    });
  }

  Future<List<Map<String, dynamic>>> getArchivedForUser(String userId) async {
    final db = await DatabaseHelper.instance.database;
    return db.query('bikes',
        where: 'user_id = ? AND archived = 1',
        whereArgs: [userId],
        orderBy: 'created_at DESC');
  }

  /// Archives or unarchives a bike. Its rides, maintenance logs and totals
  /// are untouched — that is the whole point of archiving over [delete],
  /// which takes the bike's ride history with it (grill §2.1.1).
  ///
  /// An archived bike can't stay the active one (it's hidden from every
  /// picker, so the rider couldn't switch away from it), so archiving the
  /// active bike hands "active" to the most recently added bike still in the
  /// garage, in the same transaction. `synced = 0` so the flag reaches the
  /// cloud copy.
  ///
  /// [deleteServiceLogs], [deleteFuelLogs], [deletePhotos] and [resetMiles]
  /// only apply when archiving, and run in the same transaction so a
  /// half-cleaned bike can't be left behind. Service and fuel logs go with
  /// tombstones so the cloud copies are removed too (§94.2); photos means the
  /// bike picture and the service receipts; miles means the bike's own
  /// distance and ride counters (the rides themselves stay in history).
  Future<void> setArchived(
    String id,
    bool archived, {
    bool deleteServiceLogs = false,
    bool deleteFuelLogs = false,
    bool deletePhotos = false,
    bool resetMiles = false,
  }) async {
    final db = await DatabaseHelper.instance.database;
    await db.transaction((txn) async {
      final rows = await txn.query('bikes',
          columns: ['user_id', 'is_active'], where: 'id = ?', whereArgs: [id]);
      if (rows.isEmpty) return;
      final wasActive = rows.first['is_active'] == 1;
      await txn.update(
        'bikes',
        {
          'archived': archived ? 1 : 0,
          'archived_at': archived ? DateTime.now().toIso8601String() : null,
          if (archived) 'is_active': 0,
          if (archived && deletePhotos) 'image_path': null,
          if (archived && resetMiles) 'total_distance_m': 0,
          if (archived && resetMiles) 'ride_count': 0,
          'synced': 0,
        },
        where: 'id = ?',
        whereArgs: [id],
      );
      if (archived && deleteServiceLogs) {
        // Notes and to-dos go with the logs; soft-deleted so the delete syncs.
        await txn.update(
            'bike_notes',
            {
              'deleted': 1,
              'synced': 0,
              'updated_at': DateTime.now().toUtc().toIso8601String(),
            },
            where: 'bike_id = ? AND deleted = 0',
            whereArgs: [id]);
        final logs = await txn.query('maintenance_logs',
            columns: ['id', 'receipt_id'],
            where: 'bike_id = ?',
            whereArgs: [id]);
        final now = DateTime.now().toIso8601String();
        final candidateReceipts = <String>{};
        for (final log in logs) {
          final logId = log['id'] as String;
          if (log['receipt_id'] is String) {
            candidateReceipts.add(log['receipt_id'] as String);
          }
          await txn
              .delete('maintenance_logs', where: 'id = ?', whereArgs: [logId]);
          await txn.delete('outbox',
              where: 'id = ?', whereArgs: ['maintenance:$logId']);
          await txn.insert(
            'deleted_maintenance_logs',
            {
              'id': logId,
              'user_id': rows.first['user_id'],
              'deleted_at': now,
              'synced': 0,
            },
            conflictAlgorithm: ConflictAlgorithm.replace,
          );
        }
        await _queueOrphanReceiptDeletes(
            txn, candidateReceipts, rows.first['user_id'] as String?);
      } else if (archived && deletePhotos) {
        final logs = await txn.query('maintenance_logs',
            columns: ['receipt_id'],
            where: 'bike_id = ? AND receipt_id IS NOT NULL',
            whereArgs: [id]);
        final candidateReceipts = {
          for (final l in logs)
            if (l['receipt_id'] is String) l['receipt_id'] as String,
        };
        await txn.update('maintenance_logs',
            {'receipt_path': null, 'receipt_id': null, 'synced': 0},
            where:
                'bike_id = ? AND (receipt_path IS NOT NULL OR receipt_id IS NOT NULL)',
            whereArgs: [id]);
        await _queueOrphanReceiptDeletes(
            txn, candidateReceipts, rows.first['user_id'] as String?);
      }
      if (archived && deleteFuelLogs) {
        await _tombstoneFuelLogs(txn, id, rows.first['user_id'] as String?,
            DateTime.now().toIso8601String());
      }
      if (archived && wasActive) {
        final next = await txn.query('bikes',
            columns: ['id'],
            where: 'user_id = ? AND $kRideableBike',
            whereArgs: [rows.first['user_id']],
            orderBy: 'created_at DESC',
            limit: 1);
        if (next.isNotEmpty) {
          await txn.update('bikes', {'is_active': 1},
              where: 'id = ?', whereArgs: [next.first['id']]);
        }
      }
    });
  }

  /// Archived bikes whose [kArchiveRetention] has run out, for the purge on
  /// app start.
  Future<List<Map<String, dynamic>>> getExpiredArchived(
      String userId, DateTime cutoff) async {
    final db = await DatabaseHelper.instance.database;
    return db.query('bikes',
        where: 'user_id = ? AND archived = 1 AND archived_at IS NOT NULL '
            'AND archived_at < ?',
        whereArgs: [userId, cutoff.toIso8601String()]);
  }

  Future<Map<String, dynamic>?> getById(String id) async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query('bikes', where: 'id = ?', whereArgs: [id]);
    return rows.isEmpty ? null : rows.first;
  }

  Future<void> update(Map<String, dynamic> bike) async {
    final db = await DatabaseHelper.instance.database;
    await db.update('bikes', bike, where: 'id = ?', whereArgs: [bike['id']]);
  }

  /// Deletes a bike and everything hanging off it: its rides, those rides'
  /// GPS points, its maintenance logs and its fuel logs. Only for the explicit "delete bike
  /// and all its rides" action — the default is [setArchived].
  ///
  /// Every statement runs on `txn`, deliberately. The previous version called
  /// `RideDao.deleteForBike()` / `MaintenanceDao.deleteForBike()` from inside
  /// this transaction, and those each grab `DatabaseHelper.instance.database`
  /// — the *outer* connection — and (in RideDao's case) open a second
  /// transaction on it. sqflite serializes access per connection, so that
  /// inner call blocked waiting for this transaction to commit, while this
  /// transaction sat waiting for the inner call to return: a deadlock. The
  /// delete never completed and never threw, which is exactly how it
  /// presented — "I can't delete a bike from the app", with no error.
  ///
  /// Keep this self-contained. Calling another DAO's method from inside a
  /// transaction re-introduces the same deadlock.
  ///
  /// [deletedElsewhereAt] applies a deletion made on another phone at that
  /// time.
  Future<void> delete(String id, {String? deletedElsewhereAt}) async {
    final db = await DatabaseHelper.instance.database;
    // Also marks the fill-ups' tombstones as part of this bike's delete, see
    // [FuelLogDao.withoutDeletedBikes].
    final now = deletedElsewhereAt ?? DateTime.now().toIso8601String();
    await db.transaction((txn) async {
      final owner = await txn.query('bikes',
          columns: ['user_id'], where: 'id = ?', whereArgs: [id]);
      // Fuel logs are tombstoned rather than just dropped, so SyncManager
      // removes their cloud copies too and a full pull can't restore them.
      await _tombstoneFuelLogs(txn, id,
          owner.isEmpty ? null : owner.first['user_id'] as String?, now);
      final rides = await txn.query(
        'rides',
        columns: ['id'],
        where: 'bike_id = ?',
        whereArgs: [id],
      );
      for (final ride in rides) {
        await txn.delete('ride_points',
            where: 'ride_id = ?', whereArgs: [ride['id']]);
        await txn.delete('impact_events',
            where: 'ride_id = ?', whereArgs: [ride['id']]);
        // A share still queued would post the deleted ride publicly.
        await txn.delete('outbox',
            where: 'id = ?', whereArgs: ['share:${ride['id']}']);
      }
      await txn.delete('rides', where: 'bike_id = ?', whereArgs: [id]);
      final receiptRows = await txn.query('maintenance_logs',
          columns: ['receipt_id'],
          where: 'bike_id = ? AND receipt_id IS NOT NULL',
          whereArgs: [id]);
      final bikeReceipts = {
        for (final r in receiptRows)
          if (r['receipt_id'] is String) r['receipt_id'] as String,
      };
      await txn
          .delete('maintenance_logs', where: 'bike_id = ?', whereArgs: [id]);
      await _queueOrphanReceiptDeletes(txn, bikeReceipts,
          owner.isEmpty ? null : owner.first['user_id'] as String?);
      // The cloud copies go with the bike (CloudRepository.deleteBikeRemote).
      await txn.delete('bike_notes', where: 'bike_id = ?', whereArgs: [id]);
      await txn.delete('bike_maintenance_configs',
          where: 'bike_id = ?', whereArgs: [id]);
      for (final table in const [
        'bike_maintenance_profiles',
        'bike_paperwork',
        'maintenance_settings_base',
        'precheck_issues',
        'detection_odometer_credits',
      ]) {
        await txn.delete(table, where: 'bike_id = ?', whereArgs: [id]);
      }
      await txn
          .delete('bike_running_costs', where: 'bike_id = ?', whereArgs: [id]);
      await txn.delete('bikes', where: 'id = ?', whereArgs: [id]);

      // Tombstone, written in the SAME transaction as the delete so the two
      // can never disagree. Deleting locally is not enough on its own:
      // CloudRepository.downloadBikes re-adds "anything missing locally", so
      // without this the bike reappeared on the next sync — still selectable
      // on the record screen, still in the rider's forums. See issues §12.
      await txn.insert(
        'deleted_bikes',
        {
          'id': id,
          'user_id': owner.isEmpty ? null : owner.first['user_id'] as String?,
          'deleted_at': now,
          'synced': 0,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    });
  }

  /// Whether bike [id] holds anything newer than [at], or anything the phone
  /// that deleted it at [at] can't have seen: a change still to upload, or a
  /// ride being recorded.
  Future<bool> hasNewsSince(String id, String at) async {
    final db = await DatabaseHelper.instance.database;
    final since = DateTime.parse(at);
    for (final (table, key) in _syncedTables) {
      final rows = await db.query(table, where: '$key = ?', whereArgs: [id]);
      for (final r in rows) {
        // A recording cut off long ago is never uploaded, nor news.
        final started = DateTime.tryParse('${r['start_time']}');
        if (started != null &&
            !const ['completed', 'crash'].contains(r['status']) &&
            DateTime.now().difference(started) > const Duration(days: 1)) {
          continue;
        }
        final edited = DateTime.tryParse('${r['updated_at']}');
        if (r['synced'] != 1 || (edited != null && edited.isAfter(since))) {
          return true;
        }
      }
    }
    return false;
  }

  /// Uploads bike [id] and all of its history again: another phone deleted
  /// the cloud copies, and this one keeps the bike.
  Future<void> requeueUpload(String id) async {
    final db = await DatabaseHelper.instance.database;
    await db.transaction((txn) async {
      for (final (table, key) in _syncedTables) {
        await txn.update(
            table, {'synced': 0, if (table == 'rides') 'track_synced': 0},
            where: '$key = ?', whereArgs: [id]);
      }
    });
  }

  static const _syncedTables = [
    ('bikes', 'id'),
    ('rides', 'bike_id'),
    ('maintenance_logs', 'bike_id'),
    ('fuel_logs', 'bike_id'),
    ('bike_notes', 'bike_id'),
  ];

  static Future<void> _queueOrphanReceiptDeletes(
      Transaction txn, Set<String> receiptIds, String? userId) async {
    if (receiptIds.isEmpty) return;
    final hasOutbox = (await txn.rawQuery(
            "SELECT 1 FROM sqlite_master WHERE type='table' AND name='outbox'"))
        .isNotEmpty;
    if (!hasOutbox) return;
    final now = DateTime.now().toIso8601String();
    for (final rid in receiptIds) {
      final stillUsed = await txn.query('maintenance_logs',
          columns: ['id'], where: 'receipt_id = ?', whereArgs: [rid], limit: 1);
      if (stillUsed.isNotEmpty) continue;
      await txn.delete('outbox', where: 'id = ?', whereArgs: ['receipt:$rid']);
      if (userId != null) {
        await txn.insert(
          'outbox',
          {
            'id': 'receipt-delete:$rid',
            'kind': OutboxKind.receiptDelete,
            'payload': jsonEncode({'uid': userId, 'receiptId': rid}),
            'created_at': now,
            'attempts': 0,
            'next_attempt_at': null,
            'last_error': null,
            'status': 'pending',
            'permanent_failures': 0,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    }
  }

  /// Deletes every fill-up of [bikeId] on [txn], dropping queued uploads and
  /// writing tombstones. Raw statements on the caller's transaction on
  /// purpose — calling FuelLogDao here would deadlock (see [delete]).
  static Future<void> _tombstoneFuelLogs(
      Transaction txn, String bikeId, String? userId, String now) async {
    final logs = await txn.query('fuel_logs',
        columns: ['id'], where: 'bike_id = ?', whereArgs: [bikeId]);
    for (final log in logs) {
      final logId = log['id'] as String;
      await txn.delete('fuel_logs', where: 'id = ?', whereArgs: [logId]);
      await txn.delete('outbox', where: 'id = ?', whereArgs: ['fuel:$logId']);
      await txn.insert(
        'deleted_fuel_logs',
        {'id': logId, 'user_id': userId, 'deleted_at': now, 'synced': 0},
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }

  /// Ids this device has deleted. The download path must skip these.
  Future<Set<String>> deletedIds() async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query('deleted_bikes', columns: ['id']);
    return rows.map((r) => r['id'] as String).toSet();
  }

  /// [userId]'s tombstones whose remote copy still needs deleting. Another
  /// account's wait for that rider: deleting "their" bike from this account
  /// finds nothing and would mark it done. Unowned (pre-v35) rows are
  /// included.
  Future<List<String>> pendingRemoteDeletions(String userId) async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query('deleted_bikes',
        columns: ['id'],
        where: 'synced = 0 AND (user_id = ? OR user_id IS NULL)',
        whereArgs: [userId]);
    return rows.map((r) => r['id'] as String).toList();
  }

  /// Marks a tombstone's remote delete as done. The row is kept, not removed —
  /// another device that still has the bike would otherwise reintroduce it.
  Future<void> markDeletionSynced(String id) async {
    final db = await DatabaseHelper.instance.database;
    await db.update('deleted_bikes', {'synced': 1},
        where: 'id = ?', whereArgs: [id]);
  }

  Future<void> setActive(String id, String userId) async {
    final db = await DatabaseHelper.instance.database;
    await db.transaction((txn) async {
      await txn.update('bikes', {'is_active': 0},
          where: 'user_id = ?', whereArgs: [userId]);
      await txn.update('bikes', {'is_active': 1},
          where: 'id = ?', whereArgs: [id]);
    });
  }

  /// Makes sure [userId] has an active bike whenever they have a rideable
  /// one: a sync can archive or hibernate this phone's active bike, and which
  /// bike is active is not synced. Same hand-over as [setArchived]. Returns
  /// whether anything changed.
  Future<bool> ensureActiveBike(String userId) async {
    final db = await DatabaseHelper.instance.database;
    return db.transaction((txn) async {
      final rideable = await txn.query('bikes',
          columns: ['id', 'is_active'],
          where: 'user_id = ? AND $kRideableBike',
          whereArgs: [userId],
          orderBy: 'created_at DESC');
      if (rideable.isEmpty || rideable.any((b) => b['is_active'] == 1)) {
        return false;
      }
      await txn.update('bikes', {'is_active': 0},
          where: 'user_id = ? AND is_active = 1', whereArgs: [userId]);
      await txn.update('bikes', {'is_active': 1},
          where: 'id = ?', whereArgs: [rideable.first['id']]);
      return true;
    });
  }

  /// Moves one ride's contribution from one bike to another.
  ///
  /// Needed because auto-detected rides are attributed by guess (see
  /// `BikeAttributionConfidence`) and the rider can correct that afterwards.
  /// A correction that only rewrote `rides.bike_id` would leave the distance
  /// and ride count on the wrong bike forever — and since maintenance
  /// intervals are distance-based, that means both bikes' service schedules
  /// stay wrong even though history now looks right.
  ///
  /// One transaction, and `total_distance_m` is floored at zero: a bike whose
  /// stats were recomputed or edited at some point could otherwise be driven
  /// negative by subtracting a ride it never fully accumulated.
  Future<void> moveRideStats({
    required String fromBikeId,
    required String toBikeId,
    required double distanceM,
  }) async {
    if (fromBikeId == toBikeId) return;
    final db = await DatabaseHelper.instance.database;
    await db.transaction((txn) async {
      await txn.rawUpdate("""
        UPDATE bikes SET
          total_distance_m = MAX(0, total_distance_m - ?),
          ride_count = MAX(0, ride_count - 1),
          synced = 0
        WHERE id = ?
      """, [distanceM, fromBikeId]);
      await txn.rawUpdate("""
        UPDATE bikes SET
          total_distance_m = total_distance_m + ?,
          ride_count = ride_count + 1,
          synced = 0
        WHERE id = ?
      """, [distanceM, toBikeId]);
    });
  }

  Future<void> incrementStats(String id, double distanceM) async {
    final db = await DatabaseHelper.instance.database;
    await db.rawUpdate('''
      UPDATE bikes SET
        total_distance_m = total_distance_m + ?,
        ride_count = ride_count + 1,
        last_ride_at = ?,
        synced = 0
      WHERE id = ?
    ''', [distanceM, DateTime.now().toIso8601String(), id]);
  }

  Future<void> updateOdometer(String id, double odometerKm) async {
    final db = await DatabaseHelper.instance.database;
    await db.update(
      'bikes',
      {
        'odometer_km': odometerKm,
        'odometer_confirmed_at': DateTime.now().toUtc().toIso8601String(),
        'synced': 0,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Stamps [odometer_confirmed_at] without changing the stored odometer.
  Future<void> confirmOdometer(String id, {DateTime? at}) async {
    final db = await DatabaseHelper.instance.database;
    await db.update(
      'bikes',
      {
        'odometer_confirmed_at':
            (at ?? DateTime.now()).toUtc().toIso8601String(),
        'synced': 0,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Total distance (in km) credited from auto-detected trips on [bikeId]
  /// after [since].
  Future<double> creditedKmSince(String bikeId, DateTime since) async {
    final db = await DatabaseHelper.instance.database;
    final hasTable = (await db.rawQuery(
            "SELECT 1 FROM sqlite_master WHERE type='table' AND name='detection_odometer_credits'"))
        .isNotEmpty;
    if (!hasTable) return 0.0;
    final rows = await db.query(
      'detection_odometer_credits',
      columns: ['distance_m', 'credited_at'],
      where: 'bike_id = ?',
      whereArgs: [bikeId],
    );
    var totalM = 0.0;
    for (final r in rows) {
      final creditedAt = DateTime.tryParse('${r['credited_at']}');
      if (creditedAt != null && !creditedAt.isBefore(since)) {
        totalM += (r['distance_m'] as num?)?.toDouble() ?? 0.0;
      }
    }
    return totalM / 1000.0;
  }

  Future<void> updateImagePath(String id, String? imagePath) async {
    final db = await DatabaseHelper.instance.database;
    await db.update(
      'bikes',
      {
        'image_path': imagePath,
        'synced': 0,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Returns bikes for [userId] whose `image_path` is a local file path
  /// (i.e. not null and not a remote http/https URL) so they can be uploaded
  /// to the cloud.
  Future<List<Map<String, dynamic>>> getBikesWithLocalImages(
      String userId) async {
    final db = await DatabaseHelper.instance.database;
    return db.query(
      'bikes',
      where:
          "user_id = ? AND image_path IS NOT NULL AND image_path != '' AND image_path NOT LIKE 'http://%' AND image_path NOT LIKE 'https://%'",
      whereArgs: [userId],
    );
  }
}
