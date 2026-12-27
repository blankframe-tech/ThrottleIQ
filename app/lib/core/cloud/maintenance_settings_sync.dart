import 'dart:async';
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sqflite/sqflite.dart';

import '../database/database_helper.dart';

/// Cloud backup of a bike's maintenance settings (issues §88.2): the checks
/// it tracks (`bike_maintenance_configs`: intervals, enabled, notes, typical
/// cost, baselines, custom checks), its fuel price & mileage
/// (`bike_running_costs`), and since v20 its setup profile
/// (`bike_maintenance_profiles`) and paperwork expiries (`bike_paperwork`).
/// Before this, all of it lived only in SQLite and was lost on reinstall or
/// a new device.
///
/// **Where:** one document per bike at
/// `users/{uid}/private/maintenanceSettings_{bikeId}`. Deliberately NOT on
/// `users/{uid}/bikes/{bikeId}` — that doc is readable by followers
/// (`bikesVisibleTo` in firestore.rules), and what a rider pays for fuel and
/// servicing is theirs alone. `private/{docId}` is already owner-only
/// read/write, so this needed no rules change. Not under `maintenance/`
/// either: every doc there is treated as a log by
/// `CloudRepository.downloadMaintenance`.
///
/// **Upload** goes through the outbox (`OutboxKind.maintenanceSettings`),
/// queued on every local save; the delivery reads SQLite at delivery time, so
/// a queue of edits collapses into one write of the latest state.
///
/// **Two phones:** each check, each paper, the profile and the running cost
/// is one item. `maintenance_settings_base` keeps the items this phone and the
/// cloud last agreed on, so either side's change is told apart from the
/// other's: only the side that changed an item decides it, and an item gone
/// from one side since then was removed there. Changed on both, the phone that
/// uploads last wins.
class MaintenanceSettingsSync {
  MaintenanceSettingsSync._();

  static const String collection = 'private';
  static const String _docPrefix = 'maintenanceSettings_';

  static String docId(String bikeId) => '$_docPrefix$bikeId';

  static String? bikeIdOf(String docId) =>
      docId.startsWith(_docPrefix) ? docId.substring(_docPrefix.length) : null;

  /// Set once the sync has queued every bike's settings for this rider.
  static String backfilledPrefKey(String uid) =>
      'maintenance_settings_backfilled_$uid';

  static DocumentReference<Map<String, dynamic>> docRef(
    FirebaseFirestore firestore,
    String uid,
    String bikeId,
  ) =>
      firestore
          .collection('users')
          .doc(uid)
          .collection(collection)
          .doc(docId(bikeId));

  /// Columns copied per config row. `bike_id` is implied by the doc.
  static const _configColumns = [
    'service_type',
    'interval_km',
    'is_enabled',
    'notes',
    'typical_cost',
    'interval_days',
    'warn_km',
    'warn_days',
    'baseline_km',
    'baseline_date',
    'source',
    'custom_label',
  ];

  static const _profileColumns = [
    'template_id',
    'riding_profile',
    'oil_grade',
    'adapt_intervals',
    'onboarded_at',
    'last_precheck_at',
  ];

  /// The Firestore fields for [bikeId]'s current local settings, or null if
  /// the bike has none (nothing worth writing).
  ///
  /// A table with no local rows is left OUT of the result rather than sent
  /// as empty. The doc is written with `merge: true`, so on a fresh device
  /// where the rider edits one setting before the restore has run, the
  /// other table's cloud copy isn't wiped by an absence that only means
  /// "not downloaded yet".
  static Future<Map<String, dynamic>?> buildPayload(String bikeId,
      [DatabaseExecutor? executor]) async {
    final db = executor ?? await DatabaseHelper.instance.database;
    final configs = await db.query(
      'bike_maintenance_configs',
      where: 'bike_id = ?',
      whereArgs: [bikeId],
      orderBy: 'service_type',
    );
    final running = await db.query(
      'bike_running_costs',
      where: 'bike_id = ?',
      whereArgs: [bikeId],
      limit: 1,
    );
    final profile = await db.query(
      'bike_maintenance_profiles',
      where: 'bike_id = ?',
      whereArgs: [bikeId],
      limit: 1,
    );
    final paperwork = await db.query(
      'bike_paperwork',
      where: 'bike_id = ?',
      whereArgs: [bikeId],
      orderBy: 'kind',
    );
    if (configs.isEmpty &&
        running.isEmpty &&
        profile.isEmpty &&
        paperwork.isEmpty) {
      return null;
    }

    return {
      'bikeId': bikeId,
      // A placeholder profile (created by adding paperwork or a quick check
      // before setup) is not sent: on a fresh device it could otherwise
      // replace the real, set-up profile in the cloud before it's restored.
      if (profile.isNotEmpty && profile.first['onboarded_at'] != null)
        'profile': {for (final c in _profileColumns) c: profile.first[c]},
      // Unlike the tables above, paperwork is sent even when it shrinks to
      // empty once it exists: a removed document must stay removed. (Sent
      // only when the bike has a profile or other settings, so a device that
      // hasn't restored yet can't wipe the cloud copy.)
      if (paperwork.isNotEmpty || profile.isNotEmpty)
        'paperwork': [
          for (final row in paperwork)
            {
              'kind': row['kind'],
              'expires_on': row['expires_on'],
              'notes': row['notes'],
            },
        ],
      if (configs.isNotEmpty)
        'configs': [
          for (final row in configs)
            {for (final c in _configColumns) c: row[c]},
        ],
      if (running.isNotEmpty)
        'runningCost': {
          'fuel_price_per_litre': running.first['fuel_price_per_litre'],
          'km_per_litre': running.first['km_per_litre'],
        },
    };
  }

  static const _lists = {'configs': 'service_type', 'paperwork': 'kind'};

  /// Written with `updatedAt` by builds that merge by item. An older build
  /// moves only `updatedAt`, and rewrites every check with its own copy.
  static const _mergedAt = 'mergedAt';

  static Future<void> _tail = Future.value();

  /// Runs [action] alone: a cloud copy read before an upload and applied after
  /// it would undo the change just uploaded.
  static Future<T> exclusive<T>(Future<T> Function() action) {
    final result = _tail.then((_) => action());
    _tail = result.then((_) {}, onError: (_) {});
    return result;
  }

  /// [doc]'s settings by item. Null marks a row this build can't read. A
  /// column missing from the doc stays missing: unknown, not empty.
  static Map<String, Map<String, dynamic>?> _itemsOf(
      Map<String, dynamic>? doc) {
    Map<String, dynamic> known(Map raw, Map<String, dynamic> row) => {
          for (final MapEntry(:key, :value) in row.entries)
            if (raw.containsKey(key)) key: value,
        };
    final out = <String, Map<String, dynamic>?>{};
    for (final MapEntry(key: field, value: key) in _lists.entries) {
      final rows = doc?[field];
      if (rows is! List) continue;
      for (final raw in rows) {
        if (raw is! Map || raw[key] is! String) continue;
        final row = field == 'configs' ? _configRow(raw) : _paperRow(raw);
        out['$field:${raw[key]}'] = row == null ? null : known(raw, row);
      }
    }
    final profile = doc?['profile'];
    if (profile is Map && profile['template_id'] is String) {
      out['profile'] = {
        for (final c in _profileColumns)
          if (profile.containsKey(c) &&
              (profile[c] != null || !_profileRequired.contains(c)))
            c: profile[c],
      };
    }
    final running = doc?['runningCost'];
    if (running is Map) {
      out['runningCost'] = known(running, {
        for (final c in _runningColumns) c: _positiveOrNull(running[c]),
      });
    }
    return out;
  }

  static bool _same(Map<String, dynamic>? a, Map<String, dynamic>? b) =>
      a == null || b == null
          ? a == null && b == null
          : a.keys.every((k) => !b.containsKey(k) || a[k] == b[k]);

  /// What both sides should hold. Without a [base] (nothing agreed yet) every
  /// item either side has is kept, and [localWins] decides the shared ones.
  /// [stale]: the cloud copy is an older build's, so nothing it says about an
  /// item this phone knows counts.
  static Map<String, Map<String, dynamic>> _merge({
    required Map<String, dynamic>? base,
    required Map<String, Map<String, dynamic>?> local,
    required Map<String, Map<String, dynamic>?> cloud,
    required bool localWins,
    bool stale = false,
  }) {
    final out = <String, Map<String, dynamic>>{};
    for (final k in {...local.keys, ...cloud.keys}) {
      final l = local[k];
      final c = cloud[k];
      final b = base?[k] as Map<String, dynamic>?;
      final Map<String, dynamic>? pick;
      if (c == null && cloud.containsKey(k)) {
        pick = l;
      } else if (base == null) {
        pick = localWins ? l ?? c : c ?? l;
      } else if (stale) {
        pick = l ?? (b == null ? c : null);
      } else if (!k.contains(':') && (l == null || c == null)) {
        // The profile and running cost can't be removed, only not be here yet.
        pick = l ?? c;
      } else {
        pick = _same(l, b) ? c : l;
      }
      if (pick != null) out[k] = pick;
    }
    return out;
  }

  static bool _isStale(Map<String, dynamic> doc) {
    final updated = doc['updatedAt'], merged = doc[_mergedAt];
    return updated is! Timestamp ||
        merged is! Timestamp ||
        updated.toDate().difference(merged.toDate()).abs() >
            const Duration(seconds: 1);
  }

  static Future<Map<String, dynamic>?> _readBase(
      DatabaseExecutor db, String bikeId) async {
    final rows = await db.query('maintenance_settings_base',
        where: 'bike_id = ?', whereArgs: [bikeId]);
    return rows.isEmpty
        ? null
        : jsonDecode(rows.single['items'] as String) as Map<String, dynamic>;
  }

  static Future<void> _writeBase(
          DatabaseExecutor db, String bikeId, Map<String, dynamic> items) =>
      db.insert('maintenance_settings_base',
          {'bike_id': bikeId, 'items': jsonEncode(items)},
          conflictAlgorithm: ConflictAlgorithm.replace);

  /// Uploads [bikeId]'s settings, merged with what is in the cloud. [removed]
  /// is the check or paper the rider just deleted here, for a bike with no
  /// base yet to tell. Does nothing when the bike has no settings.
  static Future<void> upload(
    FirebaseFirestore Function() firestoreOf,
    String uid,
    String bikeId, {
    String? removed,
    required Duration timeout,
  }) =>
      exclusive(() async {
        final db = await DatabaseHelper.instance.database;
        final payload = await buildPayload(bikeId);
        if (payload == null) return;
        final local = _itemsOf(payload);
        final base = await _readBase(db, bikeId);
        final firestore = firestoreOf();
        final ref = docRef(firestore, uid, bikeId);
        final merged = await firestore.runTransaction((tx) async {
          final doc = (await tx.get(ref)).data();
          final cloud = _itemsOf(doc)
            ..removeWhere((k, _) =>
                !local.containsKey(k) &&
                _lists.keys.any((f) => k == '$f:$removed'));
          final out = _merge(
            base: doc == null ? null : base,
            local: local,
            cloud: cloud,
            localWins: true,
            stale: doc != null && _isStale(doc),
          );
          tx.set(
            ref,
            {
              ...payload,
              for (final f in ['profile', 'runningCost'])
                if (out[f] != null) f: out[f],
              for (final MapEntry(key: field, value: key) in _lists.entries)
                if (payload[field] is List || doc?[field] is List)
                  field: [
                    // Whole rows as they were, with any column only a newer
                    // build knows.
                    for (final row in _rows(payload, field))
                      if (identical(out['$field:${row[key]}'],
                          local['$field:${row[key]}']))
                        row,
                    for (final row in _rows(doc, field))
                      if (cloud.containsKey('$field:${row[key]}') &&
                          identical(out['$field:${row[key]}'],
                              cloud['$field:${row[key]}']))
                        row,
                  ],
              'updatedAt': FieldValue.serverTimestamp(),
              _mergedAt: FieldValue.serverTimestamp(),
            },
            SetOptions(merge: true),
          );
          return out;
        }).timeout(timeout);
        // Agreed only where this phone holds what was written; the rest
        // arrives with the next download.
        await _writeBase(db, bikeId, {
          for (final k in {...merged.keys, ...?base?.keys})
            if ((_same(local[k], merged[k]) ? merged[k] : base?[k])
                case final item?)
              k: item,
        });
      });

  static Iterable<Map> _rows(Map<String, dynamic>? doc, String field) =>
      doc?[field] is List
          ? (doc![field] as List).whereType<Map>()
          : const <Map>[];

  /// Owned bikes that have no config rows or no running-cost row locally,
  /// i.e. the ones a cloud copy could fill in. A missing setup profile alone
  /// doesn't count: a reinstall empties every table at once, and the profile
  /// (with its paperwork) is restored in the same [applyDownloaded] pass —
  /// counting it would cost a cloud read per never-set-up bike per session. Pure SQLite, so the sync
  /// cycle can skip the network entirely when there is nothing to restore.
  static Future<List<String>> bikesMissingSettings(String uid) async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.rawQuery('''
      SELECT b.id FROM bikes b
      WHERE b.user_id = ?
        AND (NOT EXISTS (SELECT 1 FROM bike_maintenance_configs c
                         WHERE c.bike_id = b.id)
             OR NOT EXISTS (SELECT 1 FROM bike_running_costs r
                            WHERE r.bike_id = b.id))
    ''', [uid]);
    return rows.map((r) => r['id'] as String).toList();
  }

  /// Owned bikes with any local settings — the one-time backfill for
  /// settings saved before this sync existed.
  static Future<List<String>> bikesWithSettings(String uid) async {
    final db = await DatabaseHelper.instance.database;
    final rows = await db.rawQuery('''
      SELECT b.id FROM bikes b
      WHERE b.user_id = ?
        AND (EXISTS (SELECT 1 FROM bike_maintenance_configs c
                     WHERE c.bike_id = b.id)
             OR EXISTS (SELECT 1 FROM bike_running_costs r
                        WHERE r.bike_id = b.id)
             OR EXISTS (SELECT 1 FROM bike_maintenance_profiles p
                        WHERE p.bike_id = b.id))
    ''', [uid]);
    return rows.map((r) => r['id'] as String).toList();
  }

  /// Brings a downloaded doc into SQLite for [bikeId]: see the class comment.
  /// Returns true if anything was written. Call it inside [exclusive], with
  /// the read of [data].
  ///
  /// Malformed entries are skipped individually; one bad config row must
  /// not cost the rider the rest of them.
  static Future<bool> applyDownloaded(
    String bikeId,
    Map<String, dynamic> data,
  ) async {
    final db = await DatabaseHelper.instance.database;
    var wrote = false;

    await db.transaction((txn) async {
      final bikeExists = (await txn.query('bikes',
              columns: ['id'], where: 'id = ?', whereArgs: [bikeId], limit: 1))
          .isNotEmpty;
      if (!bikeExists) return;

      final base = await _readBase(txn, bikeId);
      // An older build's upload carries its whole, possibly old, copy.
      if (base != null && _isStale(data)) return;
      // A change still waiting to upload is newer than the cloud.
      final waiting = await txn.query('outbox',
          columns: ['id'],
          where: "id = ? OR id LIKE ? || ':%'",
          whereArgs: List.filled(2, 'maintenance-settings:$bikeId'),
          limit: 1);
      final local = _itemsOf(await buildPayload(bikeId, txn));
      final cloud = _itemsOf(data);
      final merged = _merge(
          base: base,
          local: local,
          cloud: cloud,
          localWins: waiting.isNotEmpty);

      for (final k in {...local.keys, ...merged.keys}) {
        final item = merged[k];
        if (_same(item, local[k])) continue;
        wrote = true;
        await _writeItem(txn, bikeId, k, item);
      }
      await _writeBase(txn, bikeId, {
        for (final MapEntry(:key, :value) in cloud.entries)
          if ((value ?? base?[key]) case final item?) key: item,
      });
    });
    return wrote;
  }

  /// Stores [item] as the row [key] names, or deletes that row for null.
  static Future<void> _writeItem(DatabaseExecutor db, String bikeId, String key,
      Map<String, dynamic>? item) async {
    final split = key.indexOf(':');
    final (table, idColumn) =
        switch (key.substring(0, split < 0 ? null : split)) {
      'configs' => ('bike_maintenance_configs', 'service_type'),
      'paperwork' => ('bike_paperwork', 'kind'),
      'profile' => ('bike_maintenance_profiles', null),
      _ => ('bike_running_costs', null),
    };
    final where = 'bike_id = ?${idColumn == null ? '' : ' AND $idColumn = ?'}';
    final args = [bikeId, if (idColumn != null) key.substring(split + 1)];
    if (item == null) {
      await db.delete(table, where: where, whereArgs: args);
      return;
    }
    // An update leaves the columns the doc didn't have.
    if (item.isNotEmpty &&
        await db.update(table, item, where: where, whereArgs: args) > 0) {
      return;
    }
    await db.insert(table, {
      'bike_id': bikeId,
      ...idColumn == 'service_type' ? _configRow(item)! : item,
    });
  }

  static const _profileRequired = [
    'template_id',
    'riding_profile',
    'adapt_intervals',
  ];

  static const _runningColumns = ['fuel_price_per_litre', 'km_per_litre'];

  static Map<String, dynamic>? _paperRow(Map raw) => raw['expires_on'] is String
      ? {
          'kind': raw['kind'],
          'expires_on': raw['expires_on'],
          'notes': raw['notes'] is String ? raw['notes'] : null,
        }
      : null;

  static Map<String, dynamic>? _configRow(Map raw) {
    final serviceType = raw['service_type'];
    final interval = raw['interval_km'];
    if (serviceType is! String || serviceType.isEmpty) return null;
    // 0 is a time-only check (e.g. a battery tracked by date alone).
    if (interval is! num || interval < 0) return null;
    final enabled = raw['is_enabled'];
    final notes = raw['notes'];
    num? optNum(String k) => raw[k] is num ? raw[k] as num : null;
    String? optStr(String k) =>
        raw[k] is String && (raw[k] as String).isNotEmpty
            ? raw[k] as String
            : null;
    return {
      'service_type': serviceType,
      'interval_km': interval.toDouble(),
      'is_enabled': (enabled == 1 || enabled == true) ? 1 : 0,
      'notes': notes is String && notes.trim().isNotEmpty ? notes : null,
      'typical_cost': _positiveOrNull(raw['typical_cost']),
      'interval_days': optNum('interval_days')?.toInt(),
      'warn_km': optNum('warn_km')?.toDouble(),
      'warn_days': optNum('warn_days')?.toInt(),
      'baseline_km': optNum('baseline_km')?.toDouble(),
      'baseline_date': optStr('baseline_date'),
      // Docs backed up before v20 carry no source: those intervals were set
      // by the rider, same as the v20 migration assumes.
      'source': optStr('source') ?? 'user',
      'custom_label': optStr('custom_label'),
    };
  }

  static double? _positiveOrNull(Object? v) =>
      (v is num && v > 0) ? v.toDouble() : null;
}
