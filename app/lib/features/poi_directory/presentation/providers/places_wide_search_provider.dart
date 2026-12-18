import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/cloud/firestore_quota.dart';
import '../../../../core/utils/error_reporter.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../domain/entities/place_entity.dart';
import '../../domain/wide_search.dart';
import 'places_provider.dart';

/// SharedPreferences key holding [uid]'s widened-search history.
String wideSearchPrefKey(String uid) => 'places_wide_search_v1_$uid';

Future<WideSearchLimiter> loadWideSearchLimiter(String uid) async {
  final prefs = await SharedPreferences.getInstance();
  return WideSearchLimiter.decode(prefs.getString(wideSearchPrefKey(uid)));
}

Future<void> saveWideSearchLimiter(String uid, WideSearchLimiter l) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(wideSearchPrefKey(uid), l.encode());
}

/// The Places hub's "Search wider" run for one search text.
class WideSearchState {
  const WideSearchState({
    this.text = '',
    this.searchingKm,
    this.outcome,
    this.failed = false,
  });

  /// The search text it ran for; stale once the rider types something else.
  final String text;

  /// The tier being tried, while running.
  final double? searchingKm;
  final WideSearchOutcome? outcome;
  final bool failed;

  WideSearchOutcome? foundFor(String text) =>
      this.text == text && outcome?.result == WideSearchResult.found
          ? outcome
          : null;
}

class PlacesWideSearchNotifier extends Notifier<WideSearchState> {
  @override
  WideSearchState build() => const WideSearchState();

  /// Widens [text] from [fromRadiusKm] (see [runWideSearch]).
  Future<void> searchWider({
    required String text,
    required double fromRadiusKm,
    required bool Function(List<PlaceEntity> places, double radiusKm) hasMatch,
  }) async {
    if (state.searchingKm != null) return;
    state = WideSearchState(text: text, searchingKm: fromRadiusKm);
    try {
      final position = await ref.read(currentPositionProvider.future);
      final (lat, lng) = (position.latitude, position.longitude);
      final uid = ref.read(currentUserProvider)?.uid ?? 'signed-out';
      final cache = ref.read(placesCacheProvider);
      final limiter = await loadWideSearchLimiter(uid);
      final outcome = await runWideSearch(
        fromRadiusKm: fromRadiusKm,
        limiter: limiter,
        now: DateTime.now,
        quotaPaused: () => FirestoreQuota.instance.isPaused,
        cached: (km) => cache.nearby(lat, lng, km),
        needsServer: (km) => cache.needsWiden(lat, lng, km),
        fetch: (tier) =>
            cache.widen(lat, lng, tier.radiusKm, maxDocs: tier.maxDocs),
        hasMatch: hasMatch,
        onRecorded: () => saveWideSearchLimiter(uid, limiter),
        onTier: (tier) =>
            state = WideSearchState(text: text, searchingKm: tier.radiusKm),
      );
      state = WideSearchState(text: text, outcome: outcome);
    } catch (e, st) {
      FirestoreQuota.instance.report(e, st);
      if (isQuotaError(e)) {
        state = WideSearchState(
          text: text,
          outcome: WideSearchOutcome(
            WideSearchResult.paused,
            state.searchingKm ?? fromRadiusKm,
          ),
        );
      } else {
        reportSilently(e, st, where: 'places wide search');
        state = WideSearchState(text: text, failed: true);
      }
    }
  }
}

final placesWideSearchProvider =
    NotifierProvider<PlacesWideSearchNotifier, WideSearchState>(
        PlacesWideSearchNotifier.new);
