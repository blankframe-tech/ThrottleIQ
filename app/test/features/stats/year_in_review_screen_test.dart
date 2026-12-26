import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/services/phone_country.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:throttleiq/core/services/app_update_gate.dart'
    show kYearInReviewInstallUrl;
import 'package:throttleiq/core/theme/app_theme_style.dart';
import 'package:throttleiq/core/utils/rider_stats.dart';
import 'package:throttleiq/features/garage/domain/entities/bike_entity.dart';
import 'package:throttleiq/features/garage/presentation/providers/garage_provider.dart';
import 'package:throttleiq/features/ride/domain/entities/ride_entity.dart';
import 'package:throttleiq/features/stats/presentation/providers/rider_stats_provider.dart';
import 'package:throttleiq/features/stats/presentation/screens/year_in_review_screen.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

import '../../key_screens.dart';

RideEntity _ride(DateTime start, double km) => RideEntity(
      id: '$start',
      userId: 'u1',
      bikeId: 'b1',
      startTime: start,
      distanceM: km * 1000,
      durationSeconds: 1800,
    );

RiderStatsSummary _stats({
  List<RideEntity> all = const [],
  List<RideEntity> recent = const [],
}) =>
    RiderStatsSummary(
      allTimeAvgSpeedKmh: 0,
      allTimeTopSpeedKmh: 0,
      avgRidingScore: 0,
      mostUsedBike: null,
      totalRides: all.length,
      totalDistanceKm: 0,
      recentRides: recent,
      allRides: all,
    );

Widget _harness(Future<RiderStatsSummary> Function() load,
        {Locale locale = const Locale('en'),
        List<BikeEntity> bikes = const []}) =>
    ProviderScope(
      overrides: [
        phoneCountryProvider.overrideWith((ref) => 'BD'),
        riderStatsProvider.overrideWith((ref) => load()),
        allBikesProvider.overrideWith((ref) async => bikes),
      ],
      child: MaterialApp(
        locale: locale,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: const YearInReviewScreen(music: false),
      ),
    );

/// Lets the story play out, then steps back from the video page to the card.
Future<void> _settleOnCard(WidgetTester tester) async {
  await tester.pumpAndSettle();
  if (find.byKey(const Key('year_story_video')).evaluate().isNotEmpty) {
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pump();
  }
}

void main() {
  setUpAll(loadKeyScreenFonts);

  testWidgets('a spinner, not "No rides yet.", while loading', (tester) async {
    final pending = Completer<RiderStatsSummary>();
    await tester.pumpWidget(_harness(() => pending.future));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('No rides yet.'), findsNothing);
  });

  testWidgets('a load error offers a retry instead of "No rides yet."',
      (tester) async {
    await tester.pumpWidget(_harness(() async => throw StateError('offline')));
    await tester.pumpAndSettle();
    expect(find.text("Couldn't load your rides."), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
    expect(find.text('No rides yet.'), findsNothing);
  });

  testWidgets('an old cached summary falls back to recent rides',
      (tester) async {
    await tester.pumpWidget(_harness(
        () async => _stats(recent: [_ride(DateTime(2025, 5, 1), 42)])));
    await _settleOnCard(tester);
    expect(find.text('No rides yet.'), findsNothing);
    expect(find.textContaining('2025'), findsWidgets);
  });

  testWidgets('initialYear wins over a newer year with a few rides',
      (tester) async {
    await tester.pumpWidget(ProviderScope(
      overrides: [
        phoneCountryProvider.overrideWith((ref) => 'BD'),
        riderStatsProvider.overrideWith((ref) async => _stats(all: [
              _ride(DateTime(2026, 5, 1), 42),
              _ride(DateTime(2027, 1, 1), 3),
            ])),
        allBikesProvider.overrideWith((ref) async => []),
      ],
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: YearInReviewScreen(initialYear: 2026, music: false),
      ),
    ));
    await _settleOnCard(tester);
    expect(find.textContaining('2026'), findsWidgets);
    expect(find.text('42 km'), findsWidgets);
  });

  testWidgets('distances are grouped and share one format', (tester) async {
    await tester.pumpWidget(_harness(() async => _stats(all: [
          _ride(DateTime(2025, 5, 1), 12000),
          _ride(DateTime(2025, 6, 1), 345.6),
        ])));
    await _settleOnCard(tester);
    expect(find.text('12,345.6 km'), findsOneWidget);
    expect(find.text('12,000 km'), findsOneWidget);
  });

  testWidgets('Bangla: translated unit, labels not uppercased', (tester) async {
    await tester.pumpWidget(_harness(
        () async => _stats(all: [_ride(DateTime(2025, 5, 1), 1234)]),
        locale: const Locale('bn')));
    await _settleOnCard(tester);
    expect(find.text('1,234 কিমি'), findsWidgets);
    expect(find.textContaining(' km'), findsNothing);
    expect(find.text('মোট দূরত্ব'), findsOneWidget);
  });

  testWidgets('a deleted favourite bike leaves its row off the card',
      (tester) async {
    await tester.pumpWidget(
        _harness(() async => _stats(all: [_ride(DateTime(2025, 5, 1), 10)])));
    await _settleOnCard(tester);
    expect(find.text('Favourite bike'), findsNothing);
    expect(find.text('Unknown bike'), findsNothing);
  });

  testWidgets('shows ride time, busiest month and the change on last year',
      (tester) async {
    await tester.pumpWidget(_harness(() async => _stats(all: [
          _ride(DateTime(2024, 4, 1), 100),
          _ride(DateTime(2025, 3, 1), 50),
          _ride(DateTime(2025, 3, 8), 50),
          _ride(DateTime(2025, 9, 1), 25),
        ])));
    await _settleOnCard(tester);
    expect(find.text('1.5 h'), findsOneWidget); // 3 rides × 30 min
    expect(find.text('March'), findsOneWidget);
    expect(find.text('+25% vs 2024'), findsOneWidget);
  });

  testWidgets('the exported card is square-cornered with fixed colours',
      (tester) async {
    await tester.pumpWidget(
        _harness(() async => _stats(all: [_ride(DateTime(2025, 5, 1), 10)])));
    await _settleOnCard(tester);
    final card =
        tester.widget<Container>(find.byKey(const Key('year_in_review_card')));
    final deco = card.decoration! as BoxDecoration;
    expect(deco.borderRadius, isNull);
    expect((deco.gradient! as LinearGradient).colors.first,
        AppColorPalette.sportDark.ink);
  });

  testWidgets('the exported image is always 9:16, phone or iPad',
      (tester) async {
    for (final screen in const [Size(390, 844), Size(1366, 1024)]) {
      tester.view.physicalSize = screen;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
          _harness(() async => _stats(all: [_ride(DateTime(2025, 5, 1), 10)])));
      await _settleOnCard(tester);
      final boundary = tester.renderObject<RenderRepaintBoundary>(find
          .ancestor(
              of: find.byKey(const Key('year_in_review_card')),
              matching: find.byType(RepaintBoundary))
          .first);
      expect(boundary.size, const Size(360, 640), reason: '$screen');
    }
  });

  testWidgets('a full Bangla card fits, with logo and store QR',
      (tester) async {
    await tester.pumpWidget(_harness(
        () async => _stats(all: [
              // The current year: the longest ("so far") heading.
              _ride(DateTime(DateTime.now().year - 1, 1, 1), 100),
              _ride(DateTime(DateTime.now().year, 1, 1), 12345.6),
              _ride(DateTime(DateTime.now().year, 1, 2), 25),
            ]),
        locale: const Locale('bn'),
        bikes: [
          BikeEntity(
              createdAt: DateTime(2024),
              id: 'b1',
              userId: 'u1',
              brand: 'Yamaha',
              model: 'FZS V3 Fi Deluxe Special Edition')
        ]));
    await _settleOnCard(tester);
    expect(tester.takeException(), isNull); // no overflow in 360x640
    expect(find.text('প্রিয় বাইক'), findsOneWidget);
    expect(find.byType(QrImageView), findsOneWidget);
    expect(find.byType(Image), findsWidgets);
  });

  testWidgets('the current year says "so far"', (tester) async {
    final now = DateTime.now();
    await tester.pumpWidget(_harness(() async => _stats(all: [
          _ride(DateTime(now.year - 1, 1, 1), 100),
          _ride(DateTime(now.year, 1, 1), 200),
        ])));
    await _settleOnCard(tester);
    expect(find.text('My ${now.year} so far on two wheels'), findsOneWidget);
    expect(find.text('+100% vs this point in ${now.year - 1}'), findsOneWidget);
  });

  testWidgets('the year menu switches the story between years', (tester) async {
    await tester.pumpWidget(_harness(() async => _stats(all: [
          _ride(DateTime(2023, 5, 1), 10),
          _ride(DateTime(2024, 5, 1), 20),
        ])));
    await _settleOnCard(tester);
    expect(find.text('My 2024 on two wheels'), findsOneWidget);
    await tester.tap(find.byKey(const Key('year_in_review_year')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('year_in_review_year_2023')));
    await _settleOnCard(tester);
    expect(find.text('My 2023 on two wheels'), findsOneWidget);
  });

  testWidgets('no rides: a Start a ride button', (tester) async {
    await tester.pumpWidget(_harness(() async => _stats()));
    await tester.pumpAndSettle();
    expect(find.text('No rides yet.'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Start a Ride'), findsOneWidget);
  });

  testWidgets('a screen reader hears each label with its value',
      (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(_harness(() async => _stats(all: [
          _ride(DateTime(2024, 4, 1), 1000),
          _ride(DateTime(2025, 3, 1), 4210),
        ])));
    await _settleOnCard(tester);
    expect(
        tester.getSemantics(find.text('Total Rides')).label, 'Total Rides\n1');
    expect(tester.getSemantics(find.text('Total Distance')).label,
        startsWith('Total Distance\n4,210 km'));
    handle.dispose();
  });

  testWidgets('Bangla card names the busiest month in Bangla', (tester) async {
    await tester.pumpWidget(_harness(
        () async => _stats(all: [_ride(DateTime(2025, 3, 1), 40)]),
        locale: const Locale('bn')));
    await _settleOnCard(tester);
    expect(find.text('মার্চ'), findsOneWidget);
    expect(find.text('March'), findsNothing);
  });

  testWidgets('Start a ride leaves the screen for Record', (tester) async {
    // Opened the way the Rides tab does: pushed on the root navigator,
    // outside the router.
    // Tabs are branches of a StatefulShellRoute, as in app_router.dart, so
    // the root navigator's page (the shell) doesn't change on `go`.
    final router = GoRouter(initialLocation: '/home/stats', routes: [
      StatefulShellRoute.indexedStack(
        builder: (_, __, shell) => shell,
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
                path: '/home/record',
                builder: (_, __) => const Scaffold(body: Text('record'))),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/home/stats',
              builder: (context, _) => Scaffold(
                body: TextButton(
                  onPressed: () => Navigator.of(context, rootNavigator: true)
                      .push(MaterialPageRoute<void>(
                          builder: (_) =>
                              const YearInReviewScreen(music: false))),
                  child: const Text('open'),
                ),
              ),
            ),
          ]),
        ],
      ),
    ]);
    addTearDown(router.dispose);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        phoneCountryProvider.overrideWith((ref) => 'BD'),
        riderStatsProvider.overrideWith((ref) async => _stats()),
        allBikesProvider.overrideWith((ref) async => []),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start a Ride'));
    await tester.pumpAndSettle();
    expect(find.byType(YearInReviewScreen), findsNothing);
    expect(find.text('record'), findsOneWidget);
  });

  testWidgets('small grey text clears 4.5:1 over the whole gradient',
      (tester) async {
    await tester.pumpWidget(_harness(() async => _stats(all: [
          _ride(DateTime(2024, 4, 1), 500),
          _ride(DateTime(2025, 3, 1), 100), // a drop: grey change line
        ])));
    await _settleOnCard(tester);
    final deco = tester
        .widget<Container>(find.byKey(const Key('year_in_review_card')))
        .decoration! as BoxDecoration;
    double contrast(Color a, Color b) {
      final la = a.computeLuminance(), lb = b.computeLuminance();
      return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
    }

    for (final text in [
      'Total Rides',
      'Track your rides free with ThrottleIQ. Scan to get it on Google Play.',
      '−80% vs 2024',
    ]) {
      final color = tester.widget<Text>(find.text(text)).style!.color!;
      for (final bg in (deco.gradient! as LinearGradient).colors) {
        expect(contrast(color, bg), greaterThanOrEqualTo(4.5),
            reason: '"$text" on $bg');
      }
    }
  });

  // #144: the Play listing 404s for non-testers, so the shared card's QR goes
  // to the public install page, tagged ?c=yir. QrImageView keeps its data
  // private, so the widget is pinned at the source.
  test('the share card QR encodes the public install page', () {
    expect(kYearInReviewInstallUrl,
        'https://www.blankframe.tech/throttle-iq/install/?c=yir');
    final card =
        File('lib/features/stats/presentation/widgets/year_review_card.dart')
            .readAsStringSync();
    expect(card, contains('data: kYearInReviewInstallUrl'));
    expect(card, isNot(contains('kPlayStoreUrl')));
  });
}
