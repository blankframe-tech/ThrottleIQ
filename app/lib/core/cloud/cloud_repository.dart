import 'dart:io';
import 'dart:math' as math;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart' show debugPrint, visibleForTesting;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

import '../database/database_helper.dart';
import '../database/daos/bike_dao.dart';
import '../database/daos/ride_dao.dart';
import '../database/daos/ride_point_dao.dart';
import '../services/app_update_gate.dart' show roadSpeedSamplesEnabled;
import '../services/cloudinary_upload_service.dart';
import '../utils/bike_image_resolver.dart';
import '../utils/num_cast.dart';
import '../../features/social/data/repositories/ride_link_repository.dart';
import 'maintenance_settings_sync.dart';
import '../database/daos/maintenance_dao.dart';
import '../database/daos/fuel_log_dao.dart';
import '../database/daos/impact_event_dao.dart';
import '../services/crash_detection_settings.dart';
import 'impact_event_payload.dart';
import '../../features/maintenance/data/models/fuel_log_model.dart';
import 'firestore_quota.dart';
import 'last_writer_wins.dart';
import 'pull_watermark.dart';
import 'ride_track_codec.dart';

class CloudRepository {
  static final CloudRepository _instance = CloudRepository._internal();

  factory CloudRepository() => _instance;

  CloudRepository._internal() : _firestore = FirebaseFirestore.instance;

  @visibleForTesting
  CloudRepository.withFirestore(this._firestore);

  final FirebaseFirestore _firestore;

  /// Set when a download answered from the offline cache (server not
  /// reached) or left something unfetched, so the pass must not count as a
  /// complete pull. SyncManager clears it before each pass.
  bool pullIncomplete = false;

  Future<QuerySnapshot<Map<String, dynamic>>> _pullGet(
      Query<Map<String, dynamic>> query) async {
    final snap = await query.get();
    if (snap.metadata.isFromCache) pullIncomplete = true;
    return snap;
  }

  late final RideDao _rideDao = RideDao();
  late final RidePointDao _pointDao = RidePointDao();
  late final BikeDao _bikeDao = BikeDao();
  CloudinaryUploadService? _uploadService;

  CloudinaryUploadService get _cloudinaryUploadService =>
      _uploadService ??= CloudinaryUploadService();

  @visibleForTesting
  void setCloudinaryUploadServiceForTesting(CloudinaryUploadService? service) {
    _uploadService = service;
  }

  /// Deletes a bike's remote copy, and the rides hanging off it.
  ///
  /// Local deletion alone was never enough: the bike doc stayed in Firestore
  /// and [downloadBikes] pulled it straight back. The bike's rides go too, or
  /// [downloadRides] would resurrect orphaned rides pointing at a bike that
  /// no longer exists.
  ///
  /// Best-effort by design — the caller marks the tombstone synced only when
  /// this returns without throwing, so an offline delete is simply retried on
  /// the next sync while the local tombstone keeps the bike gone meanwhile.
  ///
  /// Only reached by an explicit "delete bike and all its rides" — the
  /// default is now archiving, which deletes nothing. Each ride's `track`
  /// chunks go too (Firestore never deletes a subcollection with its parent,
  /// so they used to be orphaned), and the deletes are committed in chunks
  /// because a single batch fails outright past 500 writes — which a bike
  /// with a long history reached easily once track chunks are counted.
  Future<void> deleteBikeRemote(String uid, String bikeId) async {
    final userDoc = _firestore.collection('users').doc(uid);

    final rides = await userDoc
        .collection('rides')
        .where('bike_id', isEqualTo: bikeId)
        .get(_serverOnly);

    // Children before parents, and the bike last: if a later chunk fails,
    // the retry re-queries by bike_id and still finds the rides it missed.
    final refs = <DocumentReference>[];
    for (final ride in rides.docs) {
      final track = await ride.reference.collection('track').get(_serverOnly);
      refs.addAll(track.docs.map((d) => d.reference));
      refs.add(_rideLinkRef(ride.id));
    }
    refs.addAll(rides.docs.map((d) => d.reference));
    try {
      final notes = await userDoc
          .collection('bikeNotes')
          .where('bike_id', isEqualTo: bikeId)
          .get(_serverOnly);
      refs.addAll(notes.docs.map((d) => d.reference));
    } on FirebaseException catch (e) {
      // Rules without `bikeNotes` refuse the query; no note can have been
      // written under them either, and the bike must still go.
      if (e.code != 'permission-denied') rethrow;
    }
    final logs = await userDoc
        .collection('maintenance')
        .where('bike_id', isEqualTo: bikeId)
        .get(_serverOnly);
    refs.addAll(logs.docs.map((d) => d.reference));
    // Its maintenance settings backup (issues §88.2) — otherwise orphaned.
    refs.add(MaintenanceSettingsSync.docRef(_firestore, uid, bikeId));
    refs.add(userDoc.collection('bikes').doc(bikeId));
    await _deleteInChunks(refs);
  }

  /// The server's copy of a bike, or null if there is none. Throws when the
  /// server can't be reached.
  Future<Map<String, dynamic>?> bikeFromServer(
          String uid, String bikeId) async =>
      (await _firestore
              .collection('users')
              .doc(uid)
              .collection('bikes')
              .doc(bikeId)
              .get(_serverOnly))
          .data();

  /// Synced collections whose deletions reach the rider's other phones, and
  /// the local table holding this phone's tombstones for each.
  static const _deletionTables = {
    'bikes': 'deleted_bikes',
    'rides': 'deleted_rides',
    'maintenance': 'deleted_maintenance_logs',
    'fuelLogs': 'deleted_fuel_logs',
  };

  /// `{collection: {id: deleted_at}}` for every row deleted on any phone.
  /// Kept in one owner-only doc, not as `deleted` docs in the collections:
  /// builds that don't know it never read it.
  /// shortcut: one doc, never pruned; Firestore's index limit is about 20,000
  /// deletions per rider, split it by year before that.
  DocumentReference<Map<String, dynamic>> _deletedRowsRef(String uid) =>
      _firestore
          .collection('users')
          .doc(uid)
          .collection('private')
          .doc('deletedRows');

  /// Tells the rider's other phones about rows deleted here. [ids] are the
  /// pending tombstones per collection. Runs before their cloud docs go: once
  /// a tombstone is marked synced it is never published again.
  Future<void> publishDeletions(
      String uid, Map<String, List<String>> ids) async {
    final db = await DatabaseHelper.instance.database;
    final out = <String, Map<String, Object?>>{};
    for (final MapEntry(key: collection, value: table)
        in _deletionTables.entries) {
      final pending = ids[collection]?.toSet() ?? const <String>{};
      if (pending.isEmpty) continue;
      final rows = await db.query(table,
          columns: ['id', 'deleted_at'], where: 'synced = 0');
      out[collection] = {
        for (final r in rows)
          if (pending.contains(r['id']))
            r['id'] as String: DatabaseHelper.toUtcIso(r['deleted_at']),
      };
    }
    final rides = out.remove('rides');
    for (final MapEntry(key: id, value: at) in {...?rides}.entries) {
      await _publishRideDeletion(uid, id, at);
    }
    if (out.isEmpty) return;
    await _deletedRowsRef(uid).set(out, SetOptions(merge: true));
  }

  /// Tells the other phones about the rows deleted here before build 54, which
  /// were marked synced without telling them. Rides go in a list of their own:
  /// see [RideDao.deleteWithTombstone]'s `keepTotals`. Safe to repeat.
  Future<void> publishOldDeletions(String uid) async {
    final db = await DatabaseHelper.instance.database;
    final bikesGone = [
      for (final r in await db.query('deleted_bikes', columns: ['deleted_at']))
        DateTime.parse(r['deleted_at'] as String),
    ];
    final out = <String, Map<String, Object?>>{};
    for (final MapEntry(key: collection, value: table)
        in _deletionTables.entries) {
      // The other phone may hold the only copy left of such a bike.
      if (collection == 'bikes') continue;
      final rows = await db.query(table,
          columns: ['id', 'deleted_at'],
          where: 'synced = 1 AND (user_id = ? OR user_id IS NULL)',
          whereArgs: [uid]);
      // Fill-ups that went with a deleted bike: it stays on the other phones,
      // and so does its fuel history. Older builds stamped the two apart.
      bool wentWithBike(Object? at) =>
          collection == FuelLogModel.collection &&
          bikesGone.any((b) =>
              b.difference(DateTime.parse('$at')).abs() <
              const Duration(seconds: 5));
      final ids = {
        for (final r in rows)
          if (!wentWithBike(r['deleted_at']))
            r['id'] as String: DatabaseHelper.toUtcIso(r['deleted_at']),
      };
      if (ids.isEmpty) continue;
      out[collection == 'rides' ? _oldRides : collection] = ids;
    }
    if (out.isEmpty) return;
    await _deletedRowsRef(uid).set(out, SetOptions(merge: true));
  }

  static const _oldRides = 'oldRides';

  /// Lists ride [id] as deleted. When the cloud bike is a newer edit than
  /// this phone's, its total still counts the ride and is about to replace
  /// the one here, so the ride comes off the cloud bike too, in the same
  /// transaction. A ride already listed did that, and one that never reached
  /// the cloud was never in another phone's total.
  Future<void> _publishRideDeletion(String uid, String id, Object? at) async {
    final db = await DatabaseHelper.instance.database;
    final user = _firestore.collection('users').doc(uid);
    await _firestore.runTransaction((tx) async {
      final all = (await tx.get(_deletedRowsRef(uid))).data();
      for (final listed in [all?['rides'], all?[_oldRides]]) {
        if (listed is Map && listed.containsKey(id)) return;
      }
      final ride = (await tx.get(user.collection('rides').doc(id))).data();
      if (ride?['status'] == 'completed' && ride?['bike_id'] is String) {
        final mine = await db.query('bikes',
            columns: ['updated_at'],
            where: 'id = ?',
            whereArgs: [ride!['bike_id']]);
        final bikeRef = user.collection('bikes').doc(ride['bike_id'] as String);
        final bike = (await tx.get(bikeRef)).data();
        if (mine.isNotEmpty && LastWriterWins.remoteIsNewer(bike, mine.first)) {
          double less(String key, num by) =>
              math.max(0, ((bike![key] as num?) ?? 0).toDouble() - by);
          tx.update(bikeRef, {
            'total_distance_m':
                less('total_distance_m', (ride['distance_m'] as num?) ?? 0),
            'ride_count': less('ride_count', 1).toInt(),
            // Just past the copy it corrects: phones holding that one take
            // this, and any later edit still wins.
            'updated_at': LastWriterWins.stamp(bike!['updated_at'])!
                .toUtc()
                .add(const Duration(milliseconds: 1))
                .toIso8601String(),
            'syncedAt': FieldValue.serverTimestamp(),
          });
        }
      }
      tx.set(
          _deletedRowsRef(uid),
          {
            'rides': {id: at}
          },
          SetOptions(merge: true));
    });
  }

  /// Removes the bikes, rides, service logs and fill-ups the rider deleted on
  /// another phone. The bike's cloud copy already carries a ride's
  /// subtraction; [RideDao.deleteWithTombstone] repeats it only on a bike row
  /// that is about to overwrite that copy. A row edited after the deletion
  /// stays. Returns whether anything was removed.
  ///
  /// Each removal leaves a pending tombstone, so this phone deletes the cloud
  /// doc again in case an older copy was uploaded in between.
  Future<bool> applyRemoteDeletions(String uid) async {
    try {
      final snap = await _deletedRowsRef(uid).get();
      if (snap.metadata.isFromCache) pullIncomplete = true;
      final data = snap.data();
      if (data == null) return false;
      final db = await DatabaseHelper.instance.database;
      const viaBike = 'bike_id IN (SELECT id FROM bikes WHERE user_id = ?)';
      Future<Map<String, String>> gone(
          String collection, String table, String owned) async {
        final deleted = data[collection];
        if (deleted is! Map || deleted.isEmpty) return const {};
        final rows = await db.query(table,
            columns: ['id', 'updated_at'], where: owned, whereArgs: [uid]);
        return {
          for (final r in rows)
            if (deleted[r['id']] case final String at
                when LastWriterWins.remoteIsNewer({'updated_at': at}, r))
              r['id'] as String: at,
        };
      }

      // Bikes first, with everything of theirs still as the rider left it.
      final bikesChanged = await _applyBikeDeletions(uid, data['bikes']);

      const finished = "user_id = ? AND status IN ('completed', 'crash')";
      final oldRides = await gone(_oldRides, 'rides', finished);
      for (final MapEntry(key: id, value: at) in oldRides.entries) {
        await _rideDao.deleteWithTombstone(id,
            userId: uid, deletedElsewhereAt: at, keepTotals: true);
      }
      final rides = await gone('rides', 'rides', finished);
      for (final MapEntry(key: id, value: at) in rides.entries) {
        await _rideDao.deleteWithTombstone(id,
            userId: uid, deletedElsewhereAt: at);
      }
      final logs = await gone('maintenance', 'maintenance_logs', viaBike);
      for (final MapEntry(key: id, value: at) in logs.entries) {
        await MaintenanceDao()
            .deleteWithTombstone([id], userId: uid, deletedElsewhereAt: at);
      }
      final fuel = await gone(FuelLogModel.collection, 'fuel_logs', viaBike);
      for (final MapEntry(key: id, value: at) in fuel.entries) {
        await FuelLogDao()
            .deleteWithTombstone([id], userId: uid, deletedElsewhereAt: at);
      }
      return bikesChanged ||
          oldRides.isNotEmpty ||
          rides.isNotEmpty ||
          logs.isNotEmpty ||
          fuel.isNotEmpty;
    } catch (e) {
      if (isQuotaError(e)) rethrow;
      pullIncomplete = true;
      debugPrint('[CloudRepository] deletions pull skipped: $e');
      return false;
    }
  }

  /// Deletes the bikes in [listed] (`{id: deleted_at}`) from this phone, with
  /// their rides and logs. A bike with something newer here stays: its cloud
  /// copies are uploaded again and it comes off the list, so that is decided
  /// once.
  Future<bool> _applyBikeDeletions(String uid, Object? listed) async {
    if (listed is! Map || listed.isEmpty) return false;
    final db = await DatabaseHelper.instance.database;
    final mine = await db.query('bikes',
        columns: ['id'], where: 'user_id = ?', whereArgs: [uid]);
    var removed = false;
    for (final row in mine) {
      final id = row['id'] as String;
      final at = listed[id];
      if (at is! String || DateTime.tryParse(at) == null) continue;
      if (await _bikeDao.hasNewsSince(id, at)) {
        await _bikeDao.requeueUpload(id);
        // Sends the maintenance settings again too.
        final prefs = await SharedPreferences.getInstance();
        await prefs.remove(MaintenanceSettingsSync.backfilledPrefKey(uid));
        await _deletedRowsRef(uid).set({
          'bikes': {id: FieldValue.delete()}
        }, SetOptions(merge: true));
        continue;
      }
      await _bikeDao.delete(id, deletedElsewhereAt: at);
      removed = true;
    }
    if (removed) await _bikeDao.ensureActiveBike(uid);
    return removed;
  }

  /// The child listings of a remote delete. A plain `.get()` on a "connected
  /// but no internet" phone silently answers from the offline cache, so only
  /// the cached children were deleted and the tombstone was still marked
  /// synced. Server-only throws offline instead, and the caller keeps the
  /// tombstone for the next cycle (critique oct27 #5).
  static const _serverOnly = GetOptions(source: Source.server);

  /// Firestore caps a batch at 500 writes; 400 leaves headroom.
  static const deleteChunkSize = 400;

  /// Splits [refs] into batches of at most [deleteChunkSize], in order.
  /// Pulled out so the chunking itself is testable without Firestore.
  @visibleForTesting
  static List<List<T>> chunkForDelete<T>(List<T> refs) => [
        for (var i = 0; i < refs.length; i += deleteChunkSize)
          refs.sublist(i, (i + deleteChunkSize).clamp(0, refs.length)),
      ];

  Future<void> _deleteInChunks(List<DocumentReference> refs) async {
    for (final chunk in chunkForDelete(refs)) {
      final batch = _firestore.batch();
      for (final ref in chunk) {
        batch.delete(ref);
      }
      await batch.commit();
    }
  }

  /// Upload unsynced rides to Firestore and mark them as synced.
  ///
  /// Last-writer-wins (C4): each ride is written unless the cloud copy is a
  /// newer edit, which then replaces the local row instead. See
  /// [_uploadLastWriterWins].
  Future<void> uploadRides(String uid, List<Map<String, dynamic>> rides) async {
    if (rides.isEmpty) return;
    final columns = await _columns('rides');
    await _uploadLastWriterWins(uid, 'rides', 'rides', rides, ridePayload,
        (remote) => rideOverwriteRow(remote, columns));
  }

  /// Uploads [rows] of [table] to `users/{uid}/[collection]` one at a time,
  /// each in a transaction that first reads the cloud copy (C4):
  /// - cloud copy older, missing, or from a pre-v28 build (no
  ///   `updated_at`): written, and the row marked synced unless it was
  ///   edited again meanwhile (its `updated_at` moved);
  /// - cloud copy newer (edited on another device): not overwritten; it
  ///   replaces the local row via [toLocal] instead, unless the row was
  ///   edited again meanwhile.
  ///
  /// Per row on purpose, as the per-item fallback of the old batch was: a
  /// single row Firestore refused used to take the whole batch down and
  /// strand a device's backlog (§11). A row that fails stays synced = 0 and
  /// is retried next cycle; its siblings get through, and the log names it.
  Future<void> _uploadLastWriterWins(
    String uid,
    String collection,
    String table,
    List<Map<String, dynamic>> rows,
    Map<String, dynamic> Function(Map<String, dynamic>) payload,
    Map<String, dynamic>? Function(Map<String, dynamic> remote) toLocal,
  ) async {
    final db = await DatabaseHelper.instance.database;
    final col = _firestore.collection('users').doc(uid).collection(collection);
    for (final row in rows) {
      final id = row['id'] as String;
      try {
        final remote =
            await LastWriterWins.setUnlessRemoteNewer(_firestore, col.doc(id), {
          ...payload(row),
          'syncedAt': FieldValue.serverTimestamp(),
        });
        if (remote == null) {
          await db.update(table, {'synced': 1},
              where: 'id = ? AND updated_at IS ?',
              whereArgs: [id, row['updated_at']]);
          continue;
        }
        final local = toLocal({...remote, 'id': id});
        if (local != null) {
          await LastWriterWins.adopt(db, table, local,
              localUpdatedAt: row['updated_at']);
        }
        debugPrint('[CloudRepository] $collection/$id: a newer copy from '
            'another device replaced this one');
      } catch (e) {
        // Over quota, every later row fails the same way: stop the pass so
        // SyncManager pauses sync (§104) instead of retrying row by row.
        if (isQuotaError(e)) rethrow;
        debugPrint('[CloudRepository] $collection upload rejected for $id: $e');
      }
    }
  }

  Future<Set<String>> _columns(String table) async {
    final db = await DatabaseHelper.instance.database;
    return (await db.rawQuery('PRAGMA table_info($table)'))
        .map((row) => row['name'] as String)
        .toSet();
  }

  /// `id -> {updated_at, synced}` of every local row of [table], for the
  /// download passes' last-writer-wins check.
  static Future<Map<String, Map<String, Object?>>> _localStamps(
          Database db, String table) async =>
      {
        for (final r
            in await db.query(table, columns: ['id', 'updated_at', 'synced']))
          r['id'] as String: r,
      };

  /// Whether a downloaded [remote] doc should replace the existing local
  /// row [local] (C4): only when it is a newer edit and the local row has
  /// no unsynced changes. A row with unsynced changes is left to the upload,
  /// whose transaction decides which copy is newer.
  @visibleForTesting
  static bool downloadReplacesLocal(
          Map<String, dynamic> remote, Map<String, Object?> local) =>
      local['synced'] == 1 &&
      LastWriterWins.remoteIsNewer(remote, Map<String, dynamic>.from(local));

  /// Whether a downloaded ride doc is a finished ride (RideDao's
  /// `completed`/`crash`). The stale `active` rows already in Firestore (see
  /// SyncManager) would otherwise come back as open-ended rides
  /// (critique oct27 #4).
  @visibleForTesting
  static bool isFinishedRideDoc(Map<String, dynamic> doc) =>
      const {'completed', 'crash'}.contains(doc['status']);

  /// A ride document as a local row: only the columns this build has,
  /// marked synced, times as UTC. A document from a pre-v28 build has
  /// device-local times with no offset; they are read in this phone's zone,
  /// which is the best guess there is (B13).
  @visibleForTesting
  static Map<String, dynamic> rideRowFromCloud(
      Map<String, dynamic> doc, Set<String> columns) {
    final row = knownRideColumnsOnly(doc, columns)..['synced'] = 1;
    for (final k in const ['start_time', 'end_time', 'created_at']) {
      if (row.containsKey(k)) row[k] = DatabaseHelper.toUtcIso(row[k]);
    }
    return row;
  }

  /// [rideRowFromCloud] for replacing an existing row: keeps this device's
  /// own trail bookkeeping and map snapshot file.
  @visibleForTesting
  static Map<String, dynamic> rideOverwriteRow(
          Map<String, dynamic> doc, Set<String> columns) =>
      rideRowFromCloud(doc, columns)
        ..remove('track_synced')
        ..remove('map_snapshot_path');

  /// Shadow-mode impacts (`impact_events`): the rider's private copy under
  /// `users/{uid}/impactEvents`, plus — once they've answered and opted in —
  /// the de-identified central `crashEvents` record (see
  /// crashEventCloudPayload). An answered row without consent removes any
  /// central copy, so withdrawing consent takes effect on the next sync.
  ///
  /// One row at a time, like [uploadRides]' fallback: a row Firestore
  /// rejects stays unsynced and is named in the log, and its siblings still
  /// go through.
  Future<void> uploadImpactEvents(
      String uid, List<Map<String, Object?>> rows) async {
    if (rows.isEmpty) return;
    final mine =
        _firestore.collection('users').doc(uid).collection('impactEvents');
    final central = _firestore.collection('crashEvents');
    final dao = ImpactEventDao();
    for (final row in rows) {
      final id = row['id'] as String;
      try {
        await mine.doc(id).set({
          ...impactEventCloudPayload(row),
          'syncedAt': FieldValue.serverTimestamp(),
        });
        final shared = crashEventCloudPayload(
          row,
          ownerUid: uid,
          platform: Platform.operatingSystem,
          consentVersion: CrashResearchConsent.version,
        );
        if (shared != null) {
          await central.doc(id).set({
            ...shared,
            'updatedAt': FieldValue.serverTimestamp(),
          });
        } else if (row['label'] != null) {
          await central.doc(id).delete();
        }
        await dao.markSynced(id, labeledAt: row['labeled_at'] as String?);
      } catch (e) {
        debugPrint(
            '[CloudRepository] impact event upload rejected for $id: $e');
      }
    }
  }

  /// A local ride row as it should be written to Firestore.
  ///
  /// `track_synced` is this device's own bookkeeping (has *my* copy of the
  /// trail gone up?) and means nothing to another device. It's also a column
  /// older app versions don't have, and [downloadRides] inserts cloud fields
  /// verbatim, so shipping it would make every new ride fail to download on
  /// a device that hasn't updated yet.
  /// `route_id`/`route_name` are only sent when the ride actually followed a
  /// saved route (schema v17, issues §78.21). An ordinary ride's document
  /// therefore looks exactly as it did before those columns existed, so a
  /// device still on an older build keeps downloading it — the same rule
  /// [bikePayload] applies to `archived`, and for the same reason.
  @visibleForTesting
  static Map<String, dynamic> ridePayload(Map<String, dynamic> ride) {
    final out = Map<String, dynamic>.from(ride)..remove('track_synced');
    if (out['route_id'] == null) {
      out.remove('route_id');
      out.remove('route_name');
    }
    // Same rule for the v25 overspeed count: a legacy ride (NULL) keeps the
    // document shape it always had; a counted ride uploads it like the other
    // event counts.
    if (out['overspeed_count'] == null) out.remove('overspeed_count');
    // And for the v26 cornering/g/elevation figures, each on its own: a
    // ride can have elevation (backfilled) but no lean (never measured).
    for (final key in rideV26PayloadKeys) {
      if (out[key] == null) out.remove(key);
    }
    for (final key in rideV34PayloadKeys) {
      if (out[key] == null) out.remove(key);
    }
    for (final key in rideV28PayloadKeys) {
      if (out[key] == null) out.remove(key);
    }
    return out;
  }

  /// The schema v28 ride columns (phone placement, achieved IMU rate),
  /// dropped from the payload when NULL like [rideV26PayloadKeys].
  @visibleForTesting
  static const rideV28PayloadKeys = ['phone_placement', 'imu_rate_hz'];

  /// The schema v34 ride columns (lean per side), dropped when NULL too.
  @visibleForTesting
  static const rideV34PayloadKeys = ['max_lean_left_deg', 'max_lean_right_deg'];

  /// The schema v26 ride columns, dropped from the payload when NULL.
  @visibleForTesting
  static const rideV26PayloadKeys = [
    'max_lean_deg',
    'peak_lateral_g',
    'peak_accel_g',
    'peak_brake_g',
    'elevation_gain_m',
    'elevation_loss_m',
  ];

  /// Drops keys with no matching column, so a document written by a newer
  /// build still lands (minus the fields this one can't store) rather than
  /// being skipped whole. See [downloadRides].
  @visibleForTesting
  static Map<String, dynamic> knownRideColumnsOnly(
          Map<String, dynamic> data, Set<String> columns) =>
      {
        for (final entry in data.entries)
          if (columns.contains(entry.key)) entry.key: entry.value,
      };

  /// A local bike row as it should be written to Firestore.
  ///
  /// `archived` is only sent when set. A not-archived bike looks exactly as it
  /// did before the column existed, so a device on an older app version — whose
  /// [downloadBikes] inserts cloud fields verbatim into a table without that
  /// column — keeps downloading it. `set` replaces the whole doc, so unarchiving
  /// removes the field, which reads back as 0.
  @visibleForTesting
  static Map<String, dynamic> bikePayload(Map<String, dynamic> bike) {
    final out = Map<String, dynamic>.from(bike);
    if (out['archived'] != 1) out.remove('archived');
    // Same rule for the archive clock: only sent for an archived bike.
    if (out['archived'] != 1 || out['archived_at'] == null) {
      out.remove('archived_at');
    }
    // Hibernation (#304), same rule: an awake, never-hibernated bike keeps
    // the document shape older builds know.
    if (out['hibernated_at'] == null) out.remove('hibernated_at');
    if (out['hibernation_periods'] == null) out.remove('hibernation_periods');
    if (out['odometer_at_add_km'] == null) out.remove('odometer_at_add_km');
    if (out['odometer_confirmed_at'] == null) {
      out.remove('odometer_confirmed_at');
    }
    return out;
  }

  /// Upload unsynced bikes to Firestore and mark them as synced.
  ///
  /// If a bike has a local photo, it is uploaded to Cloudinary first so the
  /// photo survives app rebuilds and multi-device logins.
  ///
  /// Last-writer-wins and one bike at a time, like [uploadRides].
  Future<void> uploadBikes(String uid, List<Map<String, dynamic>> bikes) async {
    if (bikes.isEmpty) return;

    final bikesToUpload = <Map<String, dynamic>>[];
    for (final rawBike in bikes) {
      final bike = Map<String, dynamic>.from(rawBike);
      final imagePath = bike['image_path'] as String?;
      if (imagePath != null &&
          imagePath.isNotEmpty &&
          !BikeImageResolver.isRemoteUrl(imagePath)) {
        // Async: also looks in the documents dir even before main.dart has
        // cached it, so a moved-but-present photo is never cleared below.
        final resolved = await BikeImageResolver.resolvePath(imagePath);
        if (resolved != null && File(resolved).existsSync()) {
          try {
            final cloudUrl = await _cloudinaryUploadService.upload(
              File(resolved),
              folder: 'bikes/$uid',
            );
            bike['image_path'] = cloudUrl;
            await _bikeDao.updateImagePath(bike['id'] as String, cloudUrl);
          } catch (e) {
            debugPrint(
                '[CloudRepository] bike image upload to Cloudinary failed: $e');
            // Keep local path in local DB, but avoid pushing a useless local path to Firestore.
            bike['image_path'] = null;
          }
        } else {
          // File does not exist locally, avoid pushing dead local path to Firestore.
          bike['image_path'] = null;
          // And forget it locally, or getBikesWithLocalImages picks the bike
          // up again and re-uploads it every cycle (critique oct27 #15).
          await _bikeDao.updateImagePath(bike['id'] as String, null);
        }
      }
      bikesToUpload.add(bike);
    }

    final columns = await _columns('bikes');
    await _uploadLastWriterWins(uid, 'bikes', 'bikes', bikesToUpload,
        bikePayload, (remote) => bikeOverwriteRow(remote, columns));
  }

  /// Upload unsynced maintenance logs to Firestore and mark them as synced.
  /// Last-writer-wins, see [_uploadLastWriterWins].
  Future<void> uploadMaintenance(
      String uid, List<Map<String, dynamic>> logs) async {
    if (logs.isEmpty) return;
    await _uploadLastWriterWins(uid, 'maintenance', 'maintenance_logs', logs,
        (log) => log, maintenanceOverwriteRow);
  }

  /// Uploads unsynced bike notes and to-dos (deleted ones carry
  /// `deleted: 1`, the tombstone). Last-writer-wins, see
  /// [_uploadLastWriterWins].
  Future<void> uploadBikeNotes(
      String uid, List<Map<String, dynamic>> notes) async {
    if (notes.isEmpty) return;
    await _uploadLastWriterWins(
        uid, 'bikeNotes', 'bike_notes', notes, (n) => n, bikeNoteLocalRow);
  }

  /// A cloud bike-note document as a local row.
  static Map<String, dynamic> bikeNoteLocalRow(Map<String, dynamic> doc) =>
      Map<String, dynamic>.from(doc)
        ..remove('syncedAt')
        ..['synced'] = 1;

  /// Pulls bike notes missing locally or edited later elsewhere, skipping
  /// ones whose bike was deleted here. Deleted notes arrive as `deleted: 1`
  /// rows. Same incremental contract as [downloadMaintenance].
  Future<PullResult> downloadBikeNotes(String uid, {DateTime? since}) async {
    final db = await DatabaseHelper.instance.database;
    final local = await _localStamps(db, 'bike_notes');
    final deletedBikes = await _bikeDao.deletedIds();
    final snap = await _pullGet(_sinceQuery(
        _firestore.collection('users').doc(uid).collection('bikeNotes'),
        since));
    final maxSyncedAt = newestSyncedAt(snap.docs.map((d) => d.data()));

    var pulledAny = false;
    DateTime? firstFailed;
    for (final doc in snap.docs) {
      final mine = local[doc.id];
      if (mine != null && !downloadReplacesLocal(doc.data(), mine)) continue;
      final row = bikeNoteLocalRow({...doc.data(), 'id': doc.id});
      if (deletedBikes.contains(row['bike_id'])) continue;
      try {
        if (mine == null) {
          await db.insert('bike_notes', row,
              conflictAlgorithm: ConflictAlgorithm.replace);
          pulledAny = true;
        } else if (await LastWriterWins.adopt(db, 'bike_notes', row,
            localUpdatedAt: mine['updated_at'], onlyIfSynced: true)) {
          pulledAny = true;
        }
      } catch (e) {
        debugPrint(
            '[CloudRepository] bike note download skipped for ${doc.id}: $e');
        firstFailed = earlierFailure(firstFailed, doc.data());
      }
    }
    return (
      pulledAny: pulledAny,
      maxSyncedAt: markShortOfFailures(maxSyncedAt, firstFailed),
    );
  }

  /// Uploads unsynced fuel fill-ups and marks them synced. Last-writer-wins
  /// on the `updated_at` fill-ups have carried since v27.
  Future<void> uploadFuelLogs(
      String uid, List<Map<String, dynamic>> logs) async {
    if (logs.isEmpty) return;
    await _uploadLastWriterWins(uid, FuelLogModel.collection, 'fuel_logs', logs,
        FuelLogModel.toCloudPayload, FuelLogModel.fromCloud);
  }

  /// Pulls fuel fill-ups missing locally, or edited later on another device
  /// (C4), skipping ones deleted here and ones whose bike was deleted here.
  /// Same incremental contract as [downloadMaintenance].
  Future<PullResult> downloadFuelLogs(String uid, {DateTime? since}) async {
    final db = await DatabaseHelper.instance.database;
    final local = await _localStamps(db, 'fuel_logs');
    final deletedIds = await FuelLogDao().deletedIds();
    final deletedBikes = await _bikeDao.deletedIds();
    final snap = await _pullGet(_sinceQuery(
        _firestore
            .collection('users')
            .doc(uid)
            .collection(FuelLogModel.collection),
        since));
    final maxSyncedAt = newestSyncedAt(snap.docs.map((d) => d.data()));

    var pulledAny = false;
    DateTime? firstFailed;
    for (final doc in snap.docs) {
      final mine = local[doc.id];
      if (deletedIds.contains(doc.id) ||
          (mine != null && !downloadReplacesLocal(doc.data(), mine))) {
        continue;
      }
      final row = FuelLogModel.fromCloud({...doc.data(), 'id': doc.id});
      if (row == null || deletedBikes.contains(row['bike_id'])) continue;
      try {
        if (mine == null) {
          await db.insert('fuel_logs', row,
              conflictAlgorithm: ConflictAlgorithm.replace);
          pulledAny = true;
        } else if (await LastWriterWins.adopt(db, 'fuel_logs', row,
            localUpdatedAt: mine['updated_at'], onlyIfSynced: true)) {
          pulledAny = true;
        }
      } catch (e) {
        debugPrint('[CloudRepository] fuel download skipped for ${doc.id}: $e');
        firstFailed = earlierFailure(firstFailed, doc.data());
      }
    }
    return (
      pulledAny: pulledAny,
      maxSyncedAt: markShortOfFailures(maxSyncedAt, firstFailed),
    );
  }

  /// Deletes a fill-up's remote copy. The caller marks the tombstone synced
  /// only when this returns, so an offline delete retries.
  Future<void> deleteFuelLogRemote(String uid, String logId) async {
    await _firestore
        .collection('users')
        .doc(uid)
        .collection(FuelLogModel.collection)
        .doc(logId)
        .delete();
  }

  /// Pulls bikes that exist in this rider's `users/{uid}/bikes` Firestore
  /// collection but not yet in the local DB, and inserts them locally.
  ///
  /// Until this existed, sync was upload-only: uploadBikes() pushed local
  /// writes to Firestore, but nothing ever pulled them back down. A rider
  /// signing into a second device (or reinstalling) got an empty local DB
  /// and this never noticed the cloud copy already had their bikes — the
  /// bug reported as "added bikes on the simulator, the real device install
  /// didn't have them." Runs on every sync cycle (see SyncManager), which
  /// makes it self-healing for reinstalls too, not just first login.
  ///
  /// A bike already here is replaced only by a newer edit from another
  /// device, and only while it has no unsynced local change
  /// ([downloadReplacesLocal], C4); this device's active bike and photo stay
  /// its own ([bikeOverwriteRow]).
  ///
  /// Returns whether any new bikes were pulled down (so the caller knows to
  /// invalidate garageProvider) and the newest `syncedAt` seen.
  ///
  /// [since] makes it incremental (§90.C7): only documents whose server-set
  /// `syncedAt` is newer are read. Null is a full pull — see [PullWatermark].
  Future<PullResult> downloadBikes(String uid, {DateTime? since}) async {
    final db = await DatabaseHelper.instance.database;
    final local = await _localStamps(db, 'bikes');
    // Bikes this device deleted must never come back. "Missing locally" is
    // exactly what a deleted bike looks like, so without consulting the
    // tombstones this loop faithfully re-created every bike the rider had
    // just removed — which is precisely how the delete appeared not to work.
    final deletedIds = await _bikeDao.deletedIds();
    // Same newer-schema guard as downloadRides (issues §101.C3): bikes were
    // inserted verbatim, so a field from a newer app version threw.
    final bikeColumns = (await db.rawQuery('PRAGMA table_info(bikes)'))
        .map((row) => row['name'] as String)
        .toSet();
    final snap = await _pullGet(_sinceQuery(
        _firestore.collection('users').doc(uid).collection('bikes'), since));
    final maxSyncedAt = newestSyncedAt(snap.docs.map((d) => d.data()));

    // This rider's only: another account's bikes stay on a shared phone.
    final hasLocalActive = (await db.query('bikes',
            where: 'is_active = 1 AND user_id = ?', whereArgs: [uid], limit: 1))
        .isNotEmpty;
    // Switching bikes isn't uploaded, so several docs can claim to be active:
    // the one ridden last is the rider's current bike.
    final claims = [
      for (final d in snap.docs)
        if (d.data()['is_active'] == 1 &&
            !local.containsKey(d.id) &&
            !deletedIds.contains(d.id))
          (id: d.id, at: _lastRideAt(d.data())),
    ];
    final activeId = claims.isEmpty
        ? null
        : claims.reduce((a, b) => b.at.isAfter(a.at) ? b : a).id;
    var pulledAny = false;
    DateTime? firstFailed;

    for (final doc in snap.docs) {
      final mine = local[doc.id];
      if (deletedIds.contains(doc.id)) continue;
      if (mine != null) {
        if (!downloadReplacesLocal(doc.data(), mine)) continue;
        try {
          if (await LastWriterWins.adopt(
              db, 'bikes', bikeOverwriteRow(doc.data(), bikeColumns),
              localUpdatedAt: mine['updated_at'], onlyIfSynced: true)) {
            pulledAny = true;
          }
        } catch (e) {
          debugPrint('[CloudRepository] bike update skipped for ${doc.id}: $e');
          firstFailed = earlierFailure(firstFailed, doc.data());
        }
        continue;
      }
      final data = sanitizeDownloadedBikeData(
        doc.data(),
        hasLocalActive: hasLocalActive,
        pulledAnyActive: doc.id != activeId,
      );
      try {
        await db.insert('bikes', knownRideColumnsOnly(data, bikeColumns),
            conflictAlgorithm: ConflictAlgorithm.replace);
        pulledAny = true;
      } catch (e) {
        // Same per-doc isolation as downloadRides, and it matters more here:
        // this runs first in the sync cycle, so an unguarded throw took the
        // ride and maintenance downloads down with it.
        debugPrint('[CloudRepository] bike download skipped for ${doc.id}: $e');
        firstFailed = earlierFailure(firstFailed, doc.data());
        continue;
      }
    }
    if (await _bikeDao.ensureActiveBike(uid)) pulledAny = true;
    // A bike that failed must be fetched again next cycle (issues §101.C3).
    return (
      pulledAny: pulledAny,
      maxSyncedAt: markShortOfFailures(maxSyncedAt, firstFailed),
    );
  }

  static DateTime _lastRideAt(Map<String, dynamic> bike) =>
      LastWriterWins.stamp(bike['last_ride_at']) ??
      DateTime.fromMillisecondsSinceEpoch(0);

  /// [collection] filtered to `syncedAt > since`, or unfiltered when [since]
  /// is null. A single-field range filter: served by Firestore's automatic
  /// index, no composite index needed.
  Query<Map<String, dynamic>> _sinceQuery(
          CollectionReference<Map<String, dynamic>> collection,
          DateTime? since) =>
      since == null
          ? collection
          : collection.where('syncedAt',
              isGreaterThan: Timestamp.fromDate(since));

  /// The newest `syncedAt` among [docs], or null if none carries one.
  @visibleForTesting
  static DateTime? newestSyncedAt(Iterable<Map<String, dynamic>> docs) {
    DateTime? newest;
    for (final d in docs) {
      final v = d['syncedAt'];
      final t = v is Timestamp ? v.toDate() : (v is DateTime ? v : null);
      if (t != null && (newest == null || t.isAfter(newest))) newest = t;
    }
    return newest;
  }

  /// The pull watermark to save after a download pass: [maxSyncedAt] when
  /// every doc landed, otherwise just short of the earliest failed doc's
  /// `syncedAt` ([firstFailed]), so the next incremental query
  /// (`syncedAt > mark - overlap`) asks for it again. Without this, one
  /// failed insert was skipped until the next full pull (issues §101.C3).
  @visibleForTesting
  static DateTime? markShortOfFailures(
          DateTime? maxSyncedAt, DateTime? firstFailed) =>
      firstFailed == null
          ? maxSyncedAt
          : firstFailed.subtract(const Duration(milliseconds: 1));

  /// [current] or the `syncedAt` of [failedDoc], whichever is earlier.
  static DateTime? earlierFailure(
      DateTime? current, Map<String, dynamic> failedDoc) {
    final at = newestSyncedAt([failedDoc]);
    if (at != null && (current == null || at.isBefore(current))) return at;
    return current;
  }

  /// Sanitizes downloaded bike document data before inserting it into local SQLite.
  /// Remote URLs (e.g. Cloudinary) are preserved so bike images sync across devices.
  /// Stale local file paths from another device or platform are nulled out.
  @visibleForTesting
  static Map<String, dynamic> sanitizeDownloadedBikeData(
    Map<String, dynamic> docData, {
    required bool hasLocalActive,
    required bool pulledAnyActive,
  }) {
    final data = Map<String, dynamic>.from(docData)..remove('syncedAt');
    // A remote URL (Cloudinary) is valid on any device.
    // A local file path from a different device is meaningless here.
    final remoteImagePath = data['image_path'] as String?;
    if (remoteImagePath != null &&
        BikeImageResolver.isRemoteUrl(remoteImagePath)) {
      data['image_path'] = remoteImagePath;
    } else {
      data['image_path'] = null;
    }
    // Never let a downloaded bike silently become "the" active bike
    // alongside (or instead of) one already active locally; if nothing is
    // active locally yet, let exactly the first pulled-down bike take it.
    final wasActive = data['is_active'] == 1;
    data['is_active'] =
        (wasActive && !hasLocalActive && !pulledAnyActive) ? 1 : 0;
    data['synced'] = 1;
    return data;
  }

  /// A newer bike document (C4) as the update of an existing local row.
  /// Which bike is active is this device's choice, and a photo that is not
  /// a cloud URL (null when the other device's upload failed) would only
  /// wipe this device's own copy, so both stay local.
  @visibleForTesting
  static Map<String, dynamic> bikeOverwriteRow(
      Map<String, dynamic> doc, Set<String> columns) {
    final row = knownRideColumnsOnly(
        sanitizeDownloadedBikeData(doc,
            hasLocalActive: true, pulledAnyActive: true),
        columns)
      ..remove('is_active');
    if (row['image_path'] == null) row.remove('image_path');
    if (row['odometer_confirmed_at'] == null) {
      row.remove('odometer_confirmed_at');
    }
    // bikePayload drops these once awake or unarchived, and this is an
    // UPDATE: without the explicit values, a bike woken on another device
    // stayed asleep here, and an unarchived one was purged after 90 days.
    const dropped = {'hibernated_at': null, 'archived': 0, 'archived_at': null};
    for (final MapEntry(:key, :value) in dropped.entries) {
      if (columns.contains(key)) row.putIfAbsent(key, () => value);
    }
    return row;
  }

  /// A newer maintenance document (C4) as the update of an existing local
  /// row. A receipt path from another device is a file that isn't here, so
  /// this device's own receipt is kept unless the cloud has a URL.
  static Map<String, dynamic> maintenanceOverwriteRow(
      Map<String, dynamic> doc) {
    final row = Map<String, dynamic>.from(doc)..remove('syncedAt');
    final receipt = row['receipt_path'];
    if (receipt is! String || !BikeImageResolver.isRemoteUrl(receipt)) {
      row.remove('receipt_path');
    }
    return row;
  }

  /// Same shape as [downloadBikes] (missing rows, plus newer edits from
  /// another device, C4), for maintenance logs.
  ///
  /// [since]: incremental, as for [downloadBikes].
  Future<PullResult> downloadMaintenance(String uid, {DateTime? since}) async {
    final db = await DatabaseHelper.instance.database;
    final local = await _localStamps(db, 'maintenance_logs');
    // Logs deleted on this device must stay deleted (§94.2) — "missing
    // locally" is exactly what a deleted log looks like.
    final deletedIds = await MaintenanceDao().deletedIds();
    final deletedBikes = await _bikeDao.deletedIds();
    final snap = await _pullGet(_sinceQuery(
        _firestore.collection('users').doc(uid).collection('maintenance'),
        since));
    final maxSyncedAt = newestSyncedAt(snap.docs.map((d) => d.data()));

    var pulledAny = false;
    DateTime? firstFailed;
    for (final doc in snap.docs) {
      final mine = local[doc.id];
      if (deletedIds.contains(doc.id) ||
          deletedBikes.contains(doc.data()['bike_id']) ||
          (mine != null && !downloadReplacesLocal(doc.data(), mine))) {
        continue;
      }
      final data = Map<String, dynamic>.from(doc.data())..remove('syncedAt');
      data['synced'] = 1;
      try {
        if (mine == null) {
          await db.insert('maintenance_logs', data,
              conflictAlgorithm: ConflictAlgorithm.replace);
          pulledAny = true;
        } else if (await LastWriterWins.adopt(db, 'maintenance_logs',
            maintenanceOverwriteRow({...doc.data(), 'id': doc.id}),
            localUpdatedAt: mine['updated_at'], onlyIfSynced: true)) {
          pulledAny = true;
        }
      } catch (e) {
        debugPrint(
            '[CloudRepository] maintenance download skipped for ${doc.id}: $e');
        firstFailed = earlierFailure(firstFailed, doc.data());
      }
    }
    // A log this build couldn't store (e.g. one written by a newer schema)
    // must be fetched again later, so the watermark stops short of it.
    // Without this, an older build skipped a v20 visit log and then never
    // pulled it even after upgrading (§95).
    return (
      pulledAny: pulledAny,
      maxSyncedAt: markShortOfFailures(maxSyncedAt, firstFailed),
    );
  }

  /// `uid/bikeId` pairs whose cloud settings doc was already checked this
  /// session. A bike the rider never customised has no doc and would stay
  /// "missing settings" forever, so without this every sync cycle would
  /// spend a read on it.
  final Set<String> _settingsChecked = {};

  /// Maintenance settings changed on another phone since [since]. Server only:
  /// a cached copy could undo a change this phone has just uploaded.
  Future<PullResult> downloadChangedMaintenanceSettings(String uid,
          {DateTime? since}) =>
      MaintenanceSettingsSync.exclusive(() async {
        final snap = await _firestore
            .collection('users')
            .doc(uid)
            .collection(MaintenanceSettingsSync.collection)
            .where('updatedAt',
                isGreaterThan: Timestamp.fromDate(
                    since ?? PullWatermark.floorForUnstamped))
            .get(_serverOnly);
        var pulledAny = false;
        DateTime? newest;
        for (final doc in snap.docs) {
          final data = doc.data();
          final bikeId = MaintenanceSettingsSync.bikeIdOf(doc.id);
          if (bikeId == null) continue;
          if (await MaintenanceSettingsSync.applyDownloaded(bikeId, data)) {
            pulledAny = true;
          }
          if (data['updatedAt'] case final Timestamp at
              when newest == null || at.toDate().isAfter(newest)) {
            newest = at.toDate();
          }
        }
        return (pulledAny: pulledAny, maxSyncedAt: newest);
      });

  /// Restores maintenance settings (tracked checks + running costs) for
  /// owned bikes that have none locally: a reinstall (issues §88.2), or a
  /// bike that arrived after its settings did. Must run after
  /// [downloadBikes], since a settings row can't exist without its bike.
  ///
  /// Returns true if anything was written locally.
  Future<bool> downloadMaintenanceSettings(String uid) async {
    var pulledAny = false;
    for (final bikeId
        in await MaintenanceSettingsSync.bikesMissingSettings(uid)) {
      final key = '$uid/$bikeId';
      if (_settingsChecked.contains(key)) continue;
      try {
        await MaintenanceSettingsSync.exclusive(() async {
          final data =
              (await MaintenanceSettingsSync.docRef(_firestore, uid, bikeId)
                      .get(_serverOnly))
                  .data();
          if (data != null &&
              await MaintenanceSettingsSync.applyDownloaded(bikeId, data)) {
            pulledAny = true;
          }
        });
        _settingsChecked.add(key);
      } catch (e) {
        // Left unmarked, so the next cycle tries again.
        pullIncomplete = true;
        debugPrint(
            '[CloudRepository] maintenance settings download skipped for $bikeId: $e');
      }
    }
    return pulledAny;
  }

  /// Same shape as [downloadBikes] (missing rows, plus newer edits from
  /// another device, C4), for ride *metadata* rows (the `rides` table).
  /// Deliberately does not pull
  /// `ride_points` (the GPS trail) — those were never uploaded in the first
  /// place (uploadRides only ever pushed the `rides` row), so a ride
  /// recovered this way lists in history with its stats but an empty map.
  /// Fixing that is a real gap but a materially bigger one (GPS trails are
  /// much larger payloads) — flagged here rather than silently left
  /// unaddressed.
  ///
  /// [since]: incremental, as for [downloadBikes]. Rides this device deleted
  /// (`deleted_rides`, §90.C10) are skipped, the same way [downloadBikes]
  /// skips deleted bikes.
  Future<PullResult> downloadRides(String uid, {DateTime? since}) async {
    final db = await DatabaseHelper.instance.database;
    final local = await _localStamps(db, 'rides');
    // Cloud documents are inserted verbatim, so a field written by a NEWER
    // app version than this one is an `INSERT` into a column that doesn't
    // exist here — which used to throw and silently skip the ride. Every
    // column added to `rides` since has needed its own bespoke guard on the
    // upload side; filtering to the columns this build actually has closes
    // the class instead of the instance.
    final rideColumns = (await db.rawQuery('PRAGMA table_info(rides)'))
        .map((row) => row['name'] as String)
        .toSet();
    final deletedIds = await _rideDao.deletedIds();
    // Rides of a bike deleted here stay deleted. The download runs before
    // deleteBikeRemote, and `rides.bike_id` has no foreign key to stop them.
    final deletedBikeIds = await _bikeDao.deletedIds();
    final snap = await _pullGet(_sinceQuery(
        _firestore.collection('users').doc(uid).collection('rides'), since));
    final maxSyncedAt = newestSyncedAt(snap.docs.map((d) => d.data()));

    var pulledAny = false;
    DateTime? firstFailed;
    for (final doc in snap.docs) {
      final mine = local[doc.id];
      if (!isFinishedRideDoc(doc.data()) ||
          deletedIds.contains(doc.id) ||
          deletedBikeIds.contains(doc.data()['bike_id']) ||
          (mine != null && !downloadReplacesLocal(doc.data(), mine))) {
        continue;
      }
      final data = {...doc.data(), 'id': doc.id};
      try {
        if (mine == null) {
          await db.insert(
              'rides',
              {
                ...rideRowFromCloud(data, rideColumns),
                // Whatever trail this ride has is already in the cloud — it
                // came from there. Left at the column default (0), the track
                // pass would go on to "upload" a trail this device doesn't
                // hold; harmless (no local points means nothing is written)
                // but a wasted read per downloaded ride.
                'track_synced': 1,
              },
              conflictAlgorithm: ConflictAlgorithm.replace);
          pulledAny = true;
        } else if (await LastWriterWins.adopt(
            db, 'rides', rideOverwriteRow(data, rideColumns),
            localUpdatedAt: mine['updated_at'], onlyIfSynced: true)) {
          pulledAny = true;
        }
      } catch (e) {
        // Per-doc, deliberately: unguarded, one bad row aborted the whole
        // loop and every remaining doc was silently skipped.
        debugPrint('[CloudRepository] ride download skipped for ${doc.id}: $e');
        firstFailed = earlierFailure(firstFailed, doc.data());
      }
    }
    // A failed ride is asked for again next cycle (issues §101.C3).
    return (
      pulledAny: pulledAny,
      maxSyncedAt: markShortOfFailures(maxSyncedAt, firstFailed),
    );
  }

  /// Deletes a maintenance log's remote copy (§94.2). The caller marks the
  /// tombstone synced only when this returns, so an offline delete retries.
  Future<void> deleteMaintenanceRemote(String uid, String logId) async {
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('maintenance')
        .doc(logId)
        .delete();
  }

  DocumentReference _rideLinkRef(String rideId) =>
      _firestore.collection(RideLinkRepository.collection).doc(rideId);

  /// Deletes a ride's remote copy and its `track` chunks (§90.C10). Same
  /// best-effort contract as [deleteBikeRemote]: the caller marks the
  /// tombstone synced only when this returns, so an offline delete retries.
  Future<void> deleteRideRemote(String uid, String rideId) async {
    final rideRef =
        _firestore.collection('users').doc(uid).collection('rides').doc(rideId);
    final track = await rideRef.collection('track').get(_serverOnly);
    await _deleteInChunks([
      ...track.docs.map((d) => d.reference),
      _rideLinkRef(rideId),
      rideRef,
    ]);
  }

  /// Uploads a ride's GPS trail as chunked `track` documents.
  ///
  /// Ride *metadata* has synced since 2026-07-23, but the point-by-point
  /// track never had — so a rider reinstalling the app got their ride list
  /// back with no lines on any map. This closes that.
  ///
  /// Idempotent: chunk documents are keyed by index and written with `set`,
  /// so re-running overwrites rather than duplicating. Deliberately called
  /// *after* the ride itself is synced, so a trail can never reference a ride
  /// doc that doesn't exist yet.
  Future<void> uploadRideTrack(String uid, String rideId) async {
    final rows = await _pointDao.getForRide(rideId);
    final chunks = chunkTrack(rows);
    if (chunks.isEmpty) return;

    final trackRef = _firestore
        .collection('users')
        .doc(uid)
        .collection('rides')
        .doc(rideId)
        .collection('track');

    // One batch per Firestore commit limit. Chunks are large documents, so
    // this stays well under the 500-op cap in practice, but the loop makes
    // that explicit rather than incidental.
    final batch = _firestore.batch();
    for (var i = 0; i < chunks.length; i++) {
      batch.set(trackRef.doc('$i'), {
        'index': i,
        'points': chunks[i],
        'syncedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
  }

  /// Pulls a ride's trail back down, on demand.
  ///
  /// Called when a ride's summary/share screen needs a polyline and the local
  /// DB has none — never eagerly for every ride, since a full history could be
  /// hundreds of thousands of points. Returns true if anything was written.
  Future<bool> downloadRideTrack(String uid, String rideId) async {
    final existing = await _pointDao.getForRide(rideId);
    if (existing.isNotEmpty) return false; // Local data wins; never clobber it.

    final snap = await _firestore
        .collection('users')
        .doc(uid)
        .collection('rides')
        .doc(rideId)
        .collection('track')
        .get();
    if (snap.docs.isEmpty) return false;

    // Sort numerically by index — doc ids are strings, so Firestore's own
    // ordering would place '10' before '2' and scramble the trail.
    final docs = snap.docs.toList()
      ..sort((a, b) {
        final ai =
            (a.data()['index'] as num?)?.toInt() ?? int.tryParse(a.id) ?? 0;
        final bi =
            (b.data()['index'] as num?)?.toInt() ?? int.tryParse(b.id) ?? 0;
        return ai.compareTo(bi);
      });

    final rows = flattenTrack([
      for (final doc in docs)
        (doc.data()['points'] as List<dynamic>? ?? const []),
    ]);
    if (rows.isEmpty) return false;

    await _pointDao.insertBatch([
      for (final row in rows) {...row, 'ride_id': rideId},
    ]);
    return true;
  }

  /// Store user profile data in Firestore
  Future<void> updateUserProfile(String uid,
      {required String displayName, String? photoUrl}) async {
    await _firestore.collection('users').doc(uid).set(
      {
        'displayName': displayName,
        if (photoUrl != null) 'photoUrl': photoUrl,
        'updatedAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
  }

  /// Get user profile from Firestore
  Future<Map<String, dynamic>?> getUserProfile(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    return doc.data();
  }

  /// Historical speed samples (km/h) for a road segment (a geohash cell —
  /// see `domain/calculators/segment_speed_aggregator.dart`), most recent
  /// day first (random order within a day), capped at [limit] (one read per
  /// sample) and kept for the session, so reopening a ride costs nothing.
  /// Empty, with no read, while [roadSpeedSamplesEnabled] is off.
  /// Read-only: the write side is
  /// `RidePersistenceCoordinator.publishSegmentBaselines`, alongside this
  /// app's other fire-and-forget post-ride writes. Samples without `day`
  /// (written before 2026-11) are skipped by the ordering.
  Future<List<double>> fetchRoadSpeedSamples(String segmentId,
      {int limit = 30}) async {
    if (!roadSpeedSamplesEnabled) return const [];
    final session = _roadSpeedSamples[_firestore] ??= {};
    final cached = session[segmentId];
    if (cached != null) return cached;
    final snapshot = await _firestore
        .collection('roadSpeedSamples')
        .doc(segmentId)
        .collection('samples')
        .orderBy('day', descending: true)
        .limit(limit)
        .get();
    final speeds = snapshot.docs
        .map((d) => asDoubleOrNull(d.data()['speedKmh']))
        .whereType<double>()
        .toList();
    // Not an empty cache answer: offline, that isn't the server's word.
    if (speeds.isNotEmpty || !snapshot.metadata.isFromCache) {
      session[segmentId] = speeds;
    }
    return speeds;
  }

  /// Per database, not per instance: callers build their own repository.
  static final _roadSpeedSamples = Expando<Map<String, List<double>>>();
}
