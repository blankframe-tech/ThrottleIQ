import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:throttleiq/core/utils/geohash_util.dart';
import 'package:throttleiq/features/poi_directory/data/models/place_model.dart';
import 'package:throttleiq/features/poi_directory/data/repositories/place_repository.dart';
import 'package:throttleiq/features/poi_directory/domain/entities/place_entity.dart';

/// On-device copy of the places around where the rider rides (issues
/// §104.1). The live ride used to read every place within 25 km from
/// Firestore at the start and after each 5 km. Now each geohash cell is read
/// whole once, and later refreshes pull only the places written since the
/// last pull (`updatedAt > lastPull`, like the ride sync's `syncedAt`).
///
/// One instance (`placesCacheProvider`) serves both the live ride (10 km
/// around the rider, every 5 km of riding, so a regular route stays cached
/// well past 5 km either side) and the Places tab. Settings clears it.
///
/// shortcut: a rating change doesn't touch `updatedAt`, so a cached list
/// card can show another rider's rating up to [cellMaxAge] old (the detail
/// screen streams it live; this rider's own review goes through
/// [noteRating]); bump `updatedAt` in the review write if that matters.
class RidePlacesCache {
  RidePlacesCache({
    required this.fetchCell,
    required this.fetchSince,
    this.fetchRange,
    Future<File>? file,
    DateTime Function()? clock,
  })  : _file = file ?? _defaultFile(),
        _clock = clock ?? DateTime.now;

  /// Every place in one geohash cell, from the server.
  final Future<List<PlaceEntity>> Function(String cell) fetchCell;

  /// Places with a server `updatedAt` after the given time, and the newest
  /// such `updatedAt`.
  final Future<(List<PlaceEntity>, DateTime?)> Function(DateTime since)
      fetchSince;

  /// At most `limit` places with `start <= geohash < end`, from the server.
  /// Only [widen] uses it; null in callers that never widen.
  final Future<List<PlaceEntity>> Function(String start, String end, int limit)?
      fetchRange;

  final Future<File> _file;
  final DateTime Function() _clock;

  /// shortcut: deletions and admin-script writes (no `updatedAt`) reach the
  /// cache only when a cell is re-read after this; add a tombstone field if
  /// they must show sooner.
  static const cellMaxAge = Duration(days: 14);

  static final Map<String, (double, int)> _reviewed = {};

  /// The new totals of a place this rider just reviewed, from the review's
  /// own transaction, so showing them costs no read.
  static void noteRating(String placeId, double ratingSum, int ratingCount) =>
      _reviewed[placeId] = (ratingSum, ratingCount);

  void _applyReviewed() {
    for (final e in _reviewed.entries) {
      final place = _places[e.key];
      if (place == null) continue;
      final (sum, count) = e.value;
      _places[e.key] = PlaceModel.fromMap(e.key, {
        ...PlaceModel.fromEntity(place).toCacheJson(),
        'ratingSum': sum,
        'ratingCount': count,
      }).toEntity();
    }
    _reviewed.clear();
  }

  DateTime? _lastPull;
  // Refreshes and clears run one at a time: they share the file and maps.
  Future<void> _queue = Future.value();
  final Map<String, DateTime> _cellReadAt = {};
  final Map<String, PlaceEntity> _places = {};
  // Ranges [widen] read only partly (hit their limit), by "start|end".
  // In memory only: a restart re-reads them once, and the limiter caps that.
  final Map<String, DateTime> _partialReadAt = {};
  bool _loaded = false;

  static Future<File> _defaultFile() async => File(
      '${(await getApplicationSupportDirectory()).path}/ride_places_cache.json');

  /// Cached places within [radiusKm] of ([lat], [lng]), nearest first.
  /// No network.
  Future<List<PlaceEntity>> nearby(
      double lat, double lng, double radiusKm) async {
    await _load();
    _applyReviewed();
    return PlaceRepository.nearbyViaGeohashRanges(
      latitude: lat,
      longitude: lng,
      radiusKm: radiusKm,
      now: _clock(),
      fetchRange: (prefix, _) async => [
        for (final p in _places.values)
          if (p.geohash.startsWith(prefix)) p,
      ],
    );
  }

  /// Pulls what changed since the last pull, then reads whole any cell
  /// around ([lat], [lng]) that is new or older than [cellMaxAge]. Throws
  /// when offline; what was pulled before the failure is kept.
  Future<void> refresh(double lat, double lng, double radiusKm) =>
      _serial(() => _refresh(lat, lng, radiusKm));

  /// Whether [widen] would read anything for this circle.
  Future<bool> needsWiden(double lat, double lng, double radiusKm) async {
    await _load();
    return _widenRanges(lat, lng, radiusKm, _clock()).isNotEmpty;
  }

  /// The Places hub's bounded "Search wider" read (issue #300): reads at most
  /// about [maxDocs] places (plus one read per empty range) in the parts of
  /// the circle not already cached. A range that comes back under its limit
  /// is complete, so its cells count as read whole, like [refresh]'s.
  ///
  /// shortcut: a range over its limit keeps only its first places in
  /// geohash order (one corner of the cell, not the nearest); fine while
  /// places outside Dhaka are few, revisit with a server-side search.
  Future<void> widen(
    double lat,
    double lng,
    double radiusKm, {
    required int maxDocs,
  }) =>
      _serial(() async {
        await _load();
        final now = _clock();
        final ranges = _widenRanges(lat, lng, radiusKm, now);
        if (ranges.isEmpty) return;
        final limit = math.max(1, maxDocs ~/ ranges.length);
        try {
          for (final r in ranges) {
            final places = await fetchRange!(r.start, r.end, limit);
            if (places.length < limit) {
              _places.removeWhere(
                  (_, p) => r.cells.any((c) => p.geohash.startsWith(c)));
              for (final cell in r.cells) {
                _cellReadAt[cell] = now;
              }
            } else {
              _partialReadAt['${r.start}|${r.end}'] = now;
            }
            for (final p in places) {
              _places[p.id] = p;
            }
          }
        } finally {
          _places.removeWhere((_, p) => p.isExpiredAt(now));
          await _save();
        }
      });

  /// Geohash ranges covering the circle minus what is cached: each stale
  /// cover cell whole, or, when some of its children are fresh, the runs of
  /// stale children between them (so 100 km around Dhaka skips the city
  /// cells the 10 km load already holds).
  List<({String start, String end, List<String> cells})> _widenRanges(
      double lat, double lng, double radiusKm, DateTime now) {
    bool fresh(String cell) {
      final t = _readAt(cell);
      return t != null && now.difference(t) < cellMaxAge;
    }

    final out = <({String start, String end, List<String> cells})>[];
    void add(List<String> run) {
      if (run.isEmpty) return;
      final r = (start: run.first, end: '${run.last}~', cells: run);
      final partial = _partialReadAt['${r.start}|${r.end}'];
      if (partial == null || now.difference(partial) >= cellMaxAge) out.add(r);
    }

    for (final cell in GeohashUtil.coverCircle(lat, lng, radiusKm)) {
      if (fresh(cell)) continue;
      final children = [
        for (final c in GeohashUtil.base32.split('')) '$cell$c'
      ];
      if (!children.any(fresh)) {
        add([cell]);
        continue;
      }
      var run = <String>[];
      for (final child in children) {
        if (fresh(child)) {
          add(run);
          run = [];
        } else {
          run.add(child);
        }
      }
      add(run);
    }
    return out;
  }

  /// Forgets every cached place, on the device and on disk.
  Future<void> clear() => _serial(() async {
        _loaded = true;
        _lastPull = null;
        _partialReadAt.clear();
        _cellReadAt.clear();
        _places.clear();
        final file = await _file;
        if (await file.exists()) await file.delete();
      });

  Future<void> _serial(Future<void> Function() job) {
    final next = _queue.then((_) => job());
    _queue = next.catchError((_) {});
    return next;
  }

  /// When [cell] or any coarser cell containing it was last read whole.
  DateTime? _readAt(String cell) {
    DateTime? newest;
    for (var i = 1; i <= cell.length; i++) {
      final t = _cellReadAt[cell.substring(0, i)];
      if (t != null && (newest == null || t.isAfter(newest))) newest = t;
    }
    return newest;
  }

  Future<void> _refresh(double lat, double lng, double radiusKm) async {
    await _load();
    final now = _clock();
    try {
      // The first watermark is the device clock a day back, so a fast clock
      // skips nothing. Every later one is a server `updatedAt`.
      var since = _lastPull ?? now.subtract(const Duration(days: 1));
      // Older changes are already in every still-fresh cell, and a stale cell
      // is re-read whole below: a long absence must not pull weeks of places.
      final floor = now.subtract(cellMaxAge + const Duration(days: 1));
      if (since.isBefore(floor)) since = floor;
      final (changed, newest) = await fetchSince(since);
      for (final p in changed) {
        _places[p.id] = p;
      }
      _lastPull = newest ?? since;

      for (final cell in GeohashUtil.coverCircle(lat, lng, radiusKm)) {
        // The Places tab reads coarser cells than the ride; either counts.
        final readAt = _readAt(cell);
        if (readAt != null && now.difference(readAt) < cellMaxAge) continue;
        final places = await fetchCell(cell);
        // Whole-cell read: drops places deleted on the server.
        _places.removeWhere((_, p) => p.geohash.startsWith(cell));
        for (final p in places) {
          _places[p.id] = p;
        }
        _cellReadAt[cell] = now;
      }
    } finally {
      _places.removeWhere((_, p) => p.isExpiredAt(now));
      await _save();
    }
  }

  Future<void> _load() async {
    if (_loaded) return;
    _loaded = true;
    try {
      final file = await _file;
      if (!await file.exists()) return;
      final json =
          jsonDecode(await file.readAsString()) as Map<String, dynamic>;
      final lastPull = json['lastPull'] as int?;
      _lastPull = lastPull == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(lastPull);
      (json['cells'] as Map<String, dynamic>).forEach((cell, ms) =>
          _cellReadAt[cell] = DateTime.fromMillisecondsSinceEpoch(ms as int));
      (json['places'] as Map<String, dynamic>).forEach((id, data) =>
          _places[id] =
              PlaceModel.fromMap(id, data as Map<String, dynamic>).toEntity());
    } catch (e) {
      // A bad file costs one full pull, never the ride.
      debugPrint('[RidePlacesCache] dropping unreadable cache: $e');
      _lastPull = null;
      _cellReadAt.clear();
      _places.clear();
    }
  }

  Future<void> _save() async {
    final file = await _file;
    await file.parent.create(recursive: true);
    // Write then rename, so a kill mid-write leaves the old file whole.
    final tmp = File('${file.path}.tmp');
    await tmp.writeAsString(jsonEncode({
      'lastPull': _lastPull?.millisecondsSinceEpoch,
      'cells': {
        for (final e in _cellReadAt.entries)
          e.key: e.value.millisecondsSinceEpoch,
      },
      'places': {
        for (final p in _places.values)
          p.id: PlaceModel.fromEntity(p).toCacheJson(),
      },
    }));
    await tmp.rename(file.path);
  }
}
