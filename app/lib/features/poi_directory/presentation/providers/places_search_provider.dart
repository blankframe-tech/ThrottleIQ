import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/utils/error_reporter.dart';
import '../../domain/entities/place_entity.dart';
import '../../domain/place_tags.dart';
import '../../domain/places_query.dart';
import 'places_provider.dart';
import 'places_wide_search_provider.dart';

/// How long typing must pause before the search text is applied. Filtering
/// is client-side and cheap, but re-laying-out the map's markers and the
/// carousel on every keystroke is not.
const Duration placesSearchDebounce = Duration(milliseconds: 300);

/// SharedPreferences key for the rider's chosen radius — the one refinement
/// worth remembering between sessions (a highway tourer wants 50 km every
/// time; a city commuter, 5).
const String placesRadiusPrefKey = 'places_radius_km';

/// The Places hub's live search/filter state. See [PlacesQuery].
class PlacesQueryNotifier extends Notifier<PlacesQuery> {
  Timer? _debounce;

  @override
  PlacesQuery build() {
    ref.onDispose(() => _debounce?.cancel());
    unawaited(_restoreRadius());
    return const PlacesQuery();
  }

  Future<void> _restoreRadius() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getDouble(placesRadiusPrefKey);
      if (saved != null &&
          placesRadiusOptionsKm.contains(saved) &&
          saved != state.radiusKm) {
        state = state.copyWith(radiusKm: saved);
      }
    } catch (e, st) {
      reportNonFatal(e, st, reason: 'places: restore radius');
    }
  }

  /// Applies [text] after [placesSearchDebounce] of quiet.
  void setTextDebounced(String text) {
    _debounce?.cancel();
    _debounce = Timer(placesSearchDebounce, () => setText(text));
  }

  /// Applies [text] now (clearing the field, submitting from the keyboard).
  void setText(String text) {
    _debounce?.cancel();
    if (text != state.text) state = state.copyWith(text: text);
  }

  void setCategory(PlaceCategory? category) {
    state = category == null
        ? state.copyWith(clearCategory: true)
        : state.copyWith(category: category);
  }

  Future<void> setRadius(double radiusKm) async {
    if (radiusKm == state.radiusKm) return;
    state = state.copyWith(radiusKm: radiusKm);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble(placesRadiusPrefKey, radiusKm);
    } catch (e, st) {
      reportNonFatal(e, st, reason: 'places: persist radius');
    }
  }

  void setVerifiedOnly(bool value) =>
      state = state.copyWith(verifiedOnly: value);

  void setSort(PlacesSort sort) => state = state.copyWith(sort: sort);

  void toggleTag(PlaceTag tag) {
    final tags = {...state.tags};
    if (!tags.remove(tag)) tags.add(tag);
    state = state.copyWith(tags: tags);
  }

  /// Resets the filter sheet's refinements, keeping the search text, the
  /// selected category and the radius (each visible, and undone, on its own).
  void clearRefinements() {
    state = state.copyWith(
      verifiedOnly: false,
      sort: PlacesSort.distance,
      tags: const {},
    );
  }
}

final placesQueryProvider =
    NotifierProvider<PlacesQueryNotifier, PlacesQuery>(PlacesQueryNotifier.new);

/// The fetched batch for the selected radius — the single source the
/// list, the map and the chip counts all derive from. While a "Search wider"
/// answer for the current text stands, it is that wider batch instead.
final placesBatchProvider = Provider<AsyncValue<List<PlaceEntity>>>((ref) {
  final text = ref.watch(placesQueryProvider.select((q) => q.text));
  final wide = ref.watch(placesWideSearchProvider).foundFor(text);
  if (wide != null) return AsyncData(wide.places);
  final radius = ref.watch(placesQueryProvider.select((q) => q.radiusKm));
  return ref.watch(nearbyPlacesProvider(radius));
});

enum PlacesViewMode { map, list }

/// Map or list. Not persisted: the list is the hub's front page (owner,
/// issue #300), and a map a rider flipped to once shouldn't stick.
final placesViewModeProvider =
    StateProvider<PlacesViewMode>((_) => PlacesViewMode.list);

/// Full-screen map: the hub hides everything above the map but the category
/// ribbon and filters, for when a rider needs fuel or a garage now. Not
/// persisted, same as the view mode.
final placesFullMapProvider = StateProvider<bool>((_) => false);

/// The place the map carousel / selected marker is on, by id.
final selectedPlaceIdProvider = StateProvider<String?>((_) => null);
