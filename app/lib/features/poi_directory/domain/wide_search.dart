import 'dart:convert';

import '../../../core/utils/error_reporter.dart';

import 'entities/place_entity.dart';

/// "Search wider" for the Places hub (issue #300). The hub loads places
/// within 10 km (`placesDefaultRadiusKm`); when a search finds nothing there,
/// the rider can widen it to these tiers, one after the other.
///
/// Every value that bounds Firestore reads lives here, in one place.
/// Worst case per rider per day: 12 × 250 + 4 × 400 = 4,600 docs (~9% of the
/// Spark plan's 50k reads), and only when each search reaches new ground:
/// fresh cached cells cost nothing and don't count against the caps.
///
/// shortcut: the caps are client-side (SharedPreferences, per uid), so a
/// modified client or cleared app data bypasses them. Upgrade once on Blaze:
/// a Cloud Function search with a server-side per-uid quota
/// (issues_open.md §135).
enum WideSearchTier {
  km25(radiusKm: 25, maxDocs: 250, perHour: 5, perDay: 12),
  km100(radiusKm: 100, maxDocs: 400, perHour: 2, perDay: 4);

  const WideSearchTier({
    required this.radiusKm,
    required this.maxDocs,
    required this.perHour,
    required this.perDay,
  });

  final double radiusKm;

  /// Hard cap on documents one widened search at this tier may read.
  final int maxDocs;
  final int perHour;
  final int perDay;
}

/// Minimum gap between two server searches at the same tier.
const Duration wideSearchCoolDown = Duration(seconds: 20);

enum WideSearchBlock { coolDown, hourCap, dayCap }

/// Rolling-window caps on widened searches, per tier. Pure: the caller owns
/// the clock and persistence ([encode] / [WideSearchLimiter.decode]).
class WideSearchLimiter {
  WideSearchLimiter([Map<WideSearchTier, List<DateTime>>? history])
      : _history = {
          for (final t in WideSearchTier.values) t: [...?history?[t]],
        };

  final Map<WideSearchTier, List<DateTime>> _history;

  /// Why a server search at [tier] is refused at [now], or null if allowed.
  /// Timestamps in the future (clock moved back) are ignored.
  WideSearchBlock? check(WideSearchTier tier, DateTime now) {
    final ages = [
      for (final t in _history[tier]!)
        if (!t.isAfter(now)) now.difference(t),
    ];
    if (ages.any((a) => a < wideSearchCoolDown)) {
      return WideSearchBlock.coolDown;
    }
    if (ages.where((a) => a < const Duration(days: 1)).length >= tier.perDay) {
      return WideSearchBlock.dayCap;
    }
    if (ages.where((a) => a < const Duration(hours: 1)).length >=
        tier.perHour) {
      return WideSearchBlock.hourCap;
    }
    return null;
  }

  void record(WideSearchTier tier, DateTime now) => _history[tier]!
    ..add(now)
    ..removeWhere((t) => now.difference(t) >= const Duration(days: 1));

  String encode() => jsonEncode({
        for (final e in _history.entries)
          e.key.name: [for (final t in e.value) t.millisecondsSinceEpoch],
      });

  /// A missing or unreadable value starts a fresh history.
  factory WideSearchLimiter.decode(String? raw) {
    if (raw == null) return WideSearchLimiter();
    try {
      final json = jsonDecode(raw) as Map<String, dynamic>;
      return WideSearchLimiter({
        for (final t in WideSearchTier.values)
          if (json[t.name] is List)
            t: [
              for (final ms in json[t.name] as List)
                DateTime.fromMillisecondsSinceEpoch(ms as int),
            ],
      });
    } catch (e, st) {
      reportSilently(e, st, where: 'wideSearch.decode');
      return WideSearchLimiter();
    }
  }
}

enum WideSearchResult { found, nothing, capped, paused }

class WideSearchOutcome {
  const WideSearchOutcome(
    this.result,
    this.radiusKm, {
    this.places = const [],
    this.block,
  });

  final WideSearchResult result;

  /// The tier that answered (found), was refused (capped, paused), or the
  /// widest one tried (nothing).
  final double radiusKm;

  /// Everything cached within [radiusKm] when found (the chips count it).
  final List<PlaceEntity> places;
  final WideSearchBlock? block;
}

/// Widens tier by tier from [fromRadiusKm] until [hasMatch] finds something.
/// Per tier: the on-device cache first (free); then, only if [needsServer],
/// the outage flag and the [limiter]; then one bounded [fetch].
Future<WideSearchOutcome> runWideSearch({
  required double fromRadiusKm,
  required WideSearchLimiter limiter,
  required DateTime Function() now,
  required bool Function() quotaPaused,
  required Future<List<PlaceEntity>> Function(double radiusKm) cached,
  required Future<bool> Function(double radiusKm) needsServer,
  required Future<void> Function(WideSearchTier tier) fetch,
  required bool Function(List<PlaceEntity> places, double radiusKm) hasMatch,
  Future<void> Function()? onRecorded,
  void Function(WideSearchTier tier)? onTier,
}) async {
  var widest = fromRadiusKm;
  for (final tier in WideSearchTier.values) {
    if (tier.radiusKm <= fromRadiusKm) continue;
    onTier?.call(tier);
    widest = tier.radiusKm;
    var places = await cached(tier.radiusKm);
    if (hasMatch(places, tier.radiusKm)) {
      return WideSearchOutcome(
        WideSearchResult.found,
        tier.radiusKm,
        places: places,
      );
    }
    if (!await needsServer(tier.radiusKm)) continue;
    if (quotaPaused()) {
      return WideSearchOutcome(WideSearchResult.paused, tier.radiusKm);
    }
    final block = limiter.check(tier, now());
    if (block != null) {
      return WideSearchOutcome(
        WideSearchResult.capped,
        tier.radiusKm,
        block: block,
      );
    }
    // Counted before the read, so a failed read still counts.
    limiter.record(tier, now());
    await onRecorded?.call();
    await fetch(tier);
    places = await cached(tier.radiusKm);
    if (hasMatch(places, tier.radiusKm)) {
      return WideSearchOutcome(
        WideSearchResult.found,
        tier.radiusKm,
        places: places,
      );
    }
  }
  return WideSearchOutcome(WideSearchResult.nothing, widest);
}
