import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/features/poi_directory/domain/entities/place_entity.dart';
import 'package:throttleiq/features/poi_directory/domain/wide_search.dart';
import 'package:throttleiq/features/poi_directory/presentation/providers/places_wide_search_provider.dart';

PlaceEntity _place(String id) => PlaceEntity(
      id: id,
      name: id,
      category: PlaceCategory.fuel,
      latitude: 23.8,
      longitude: 90.4,
      geohash: 'wh0r',
      address: '',
      createdBy: 'u',
      createdAt: DateTime.utc(2026, 12, 1),
    );

void main() {
  final t0 = DateTime(2026, 12, 19, 10);
  const k25 = WideSearchTier.km25, k100 = WideSearchTier.km100;

  group('WideSearchLimiter', () {
    test('cool-down between two searches at the same tier', () {
      final l = WideSearchLimiter()..record(k25, t0);
      expect(l.check(k25, t0.add(const Duration(seconds: 5))),
          WideSearchBlock.coolDown);
      expect(l.check(k25, t0.add(wideSearchCoolDown)), isNull);
      expect(l.check(k100, t0.add(const Duration(seconds: 5))), isNull,
          reason: 'one escalation may try 25 km then 100 km at once');
    });

    test('hourly cap, then it frees up as the hour rolls', () {
      final l = WideSearchLimiter();
      var now = t0;
      for (var i = 0; i < k25.perHour; i++) {
        expect(l.check(k25, now), isNull);
        l.record(k25, now);
        now = now.add(const Duration(minutes: 1));
      }
      expect(l.check(k25, now), WideSearchBlock.hourCap);
      expect(l.check(k25, t0.add(const Duration(minutes: 61))), isNull);
    });

    test('daily cap over a rolling 24 h', () {
      final l = WideSearchLimiter();
      for (var i = 0; i < k100.perDay; i++) {
        l.record(k100, t0.add(Duration(hours: i * 2)));
      }
      final last = t0.add(Duration(hours: (k100.perDay - 1) * 2));
      expect(l.check(k100, last.add(const Duration(hours: 2))),
          WideSearchBlock.dayCap);
      expect(
          l.check(k100, t0.add(const Duration(hours: 24, minutes: 1))), isNull);
    });

    test('tiers are capped separately', () {
      final l = WideSearchLimiter();
      for (var i = 0; i < k100.perHour; i++) {
        l.record(k100, t0.add(Duration(minutes: i)));
      }
      final now = t0.add(const Duration(minutes: 5));
      expect(l.check(k100, now), WideSearchBlock.hourCap);
      expect(l.check(k25, now), isNull);
    });

    test('future timestamps (clock moved back) are ignored', () {
      final l = WideSearchLimiter()
        ..record(k25, t0.add(const Duration(days: 3)));
      expect(l.check(k25, t0), isNull);
    });

    test('round-trips through encode/decode; garbage starts fresh', () {
      final l = WideSearchLimiter()..record(k25, t0);
      final back = WideSearchLimiter.decode(l.encode());
      expect(back.check(k25, t0.add(const Duration(seconds: 1))),
          WideSearchBlock.coolDown);
      expect(WideSearchLimiter.decode('{nope').check(k25, t0), isNull);
      expect(WideSearchLimiter.decode(null).check(k25, t0), isNull);
    });

    test('persisted per uid', () async {
      SharedPreferences.setMockInitialValues({});
      final a = await loadWideSearchLimiter('uidA');
      for (var i = 0; i < k100.perDay; i++) {
        a.record(k100, t0.add(Duration(hours: i)));
      }
      await saveWideSearchLimiter('uidA', a);
      final now = t0.add(const Duration(hours: 5));
      expect((await loadWideSearchLimiter('uidA')).check(k100, now),
          WideSearchBlock.dayCap);
      expect((await loadWideSearchLimiter('uidB')).check(k100, now), isNull);
    });
  });

  group('runWideSearch', () {
    late WideSearchLimiter limiter;
    late Map<double, List<PlaceEntity>> cache;
    late Set<double> stale;
    late List<double> fetched, tiers;
    late bool paused;
    late int saves;

    setUp(() {
      limiter = WideSearchLimiter();
      cache = {};
      stale = {25, 100};
      fetched = [];
      tiers = [];
      paused = false;
      saves = 0;
    });

    Future<WideSearchOutcome> run({
      double from = 10,
      Map<double, List<PlaceEntity>> afterFetch = const {},
    }) =>
        runWideSearch(
          fromRadiusKm: from,
          limiter: limiter,
          now: () => t0,
          quotaPaused: () => paused,
          cached: (km) async => cache[km] ?? const [],
          needsServer: (km) async => stale.contains(km),
          fetch: (tier) async {
            fetched.add(tier.radiusKm);
            stale.remove(tier.radiusKm);
            cache[tier.radiusKm] = afterFetch[tier.radiusKm] ?? const [];
          },
          hasMatch: (places, _) => places.any((p) => p.name == 'target'),
          onRecorded: () async => saves++,
          onTier: (t) => tiers.add(t.radiusKm),
        );

    test('a cached match at 25 km costs no read and no cap', () async {
      cache[25] = [_place('target')];
      final o = await run();
      expect(o.result, WideSearchResult.found);
      expect(o.radiusKm, 25);
      expect(fetched, isEmpty);
      expect(limiter.check(k25, t0), isNull);
    });

    test('escalates 25 → 100 km and finds it there', () async {
      final o = await run(afterFetch: {
        25: [_place('other')],
        100: [_place('other'), _place('target')],
      });
      expect(o.result, WideSearchResult.found);
      expect(o.radiusKm, 100);
      expect(o.places, hasLength(2));
      expect(tiers, [25, 100]);
      expect(fetched, [25, 100]);
      expect(saves, 2, reason: 'each server tier is counted and persisted');
    });

    test('nothing within 100 km', () async {
      final o = await run();
      expect(o.result, WideSearchResult.nothing);
      expect(o.radiusKm, 100);
    });

    test('a fully cached tier skips the server and moves on', () async {
      stale = {100};
      await run();
      expect(fetched, [100]);
      expect(tiers, [25, 100]);
    });

    test('starting at 25 km goes straight to 100 km', () async {
      await run(from: 25);
      expect(tiers, [100]);
    });

    test('capped keeps local results and reads nothing', () async {
      limiter.record(k25, t0.subtract(const Duration(seconds: 1)));
      final o = await run();
      expect(o.result, WideSearchResult.capped);
      expect(o.block, WideSearchBlock.coolDown);
      expect(o.radiusKm, 25);
      expect(fetched, isEmpty);
    });

    test('no widening during a quota outage', () async {
      paused = true;
      final o = await run();
      expect(o.result, WideSearchResult.paused);
      expect(fetched, isEmpty);
      expect(saves, 0);
    });

    test('tiers bound every read', () {
      for (final t in WideSearchTier.values) {
        expect(t.maxDocs, lessThanOrEqualTo(400));
      }
    });
  });
}
