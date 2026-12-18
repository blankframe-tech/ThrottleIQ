import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/core/services/app_modules.dart';
import 'package:throttleiq/core/services/module_offers.dart';
import 'package:throttleiq/core/theme/app_theme.dart';
import 'package:throttleiq/core/theme/theme_style_provider.dart';
import 'package:throttleiq/l10n/app_localizations.dart';
import 'package:throttleiq/l10n/app_localizations_en.dart';
import 'package:throttleiq/shared/widgets/module_offer_dialog.dart';

final _en = AppLocalizationsEn();

Future<(ProviderContainer, (OfferAnswer, Set<OfferPart>)?)> _showOffer(
  WidgetTester tester, {
  required bool second,
  required Map<String, Object> prefs,
  Future<void> Function(WidgetTester)? interact,
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final container = ProviderContainer();
  addTearDown(container.dispose);
  await container.read(appModulesProvider.notifier).loaded.future;

  (OfferAnswer, Set<OfferPart>)? result;
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: AppTheme.build(AppAppearance.defaultAppearance),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () async {
                  result = await showDialog<(OfferAnswer, Set<OfferPart>)>(
                    context: context,
                    builder: (_) => ModuleOfferDialog(second: second),
                  );
                },
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();

  if (interact != null) {
    await interact(tester);
    await tester.pumpAndSettle();
  }
  return (container, result);
}

void main() {
  testWidgets('(a) only places off shows one checkbox', (tester) async {
    await _showOffer(
      tester,
      second: false,
      prefs: {'module_places': false},
    );

    expect(find.byType(CheckboxListTile), findsOneWidget);
    expect(find.byKey(const Key('offer_part_places')), findsOneWidget);
    expect(
      tester
          .widget<CheckboxListTile>(find.byKey(const Key('offer_part_places')))
          .value,
      isTrue,
    );
  });

  testWidgets('(b) community off shows Connect + Forums; Connect locks Forums',
      (tester) async {
    await _showOffer(
      tester,
      second: false,
      prefs: {'module_community': CommunityMode.off.name},
    );

    expect(find.byKey(const Key('offer_part_connect')), findsOneWidget);
    expect(find.byKey(const Key('offer_part_forums')), findsOneWidget);

    CheckboxListTile forums() => tester
        .widget<CheckboxListTile>(find.byKey(const Key('offer_part_forums')));

    // Connect starts ticked, so Forums starts ticked and disabled.
    expect(forums().value, isTrue);
    expect(forums().onChanged, isNull);

    // Unticking Connect enables Forums.
    await tester.tap(find.byKey(const Key('offer_part_connect')));
    await tester.pumpAndSettle();
    expect(forums().onChanged, isNotNull);

    // Ticking Connect again locks Forums back to ticked + disabled.
    await tester.tap(find.byKey(const Key('offer_part_connect')));
    await tester.pumpAndSettle();
    expect(forums().value, isTrue);
    expect(forums().onChanged, isNull);
  });

  testWidgets('(c) offer 1 has 2 buttons, offer 2 has 3 buttons',
      (tester) async {
    await _showOffer(
      tester,
      second: false,
      prefs: {'module_places': false},
    );
    expect(find.text(_en.offerNotNow), findsOneWidget);
    expect(find.text(_en.offerTurnOn), findsOneWidget);
    expect(find.text(_en.offerRemindWeek), findsNothing);
    expect(find.text(_en.offerDontAskAgain), findsNothing);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();

    await _showOffer(
      tester,
      second: true,
      prefs: {'module_places': false},
    );
    expect(find.text(_en.offerDontAskAgain), findsOneWidget);
    expect(find.text(_en.offerRemindWeek), findsOneWidget);
    expect(find.text(_en.offerTurnOn), findsOneWidget);
    expect(find.text(_en.offerNotNow), findsNothing);
  });

  testWidgets('(d) unticking all disables Turn on', (tester) async {
    await _showOffer(
      tester,
      second: false,
      prefs: {'module_places': false},
    );

    FilledButton turnOnBtn() =>
        tester.widget<FilledButton>(find.byKey(const Key('offer_turn_on')));
    expect(turnOnBtn().onPressed, isNotNull);

    await tester.tap(find.byKey(const Key('offer_part_places')));
    await tester.pumpAndSettle();
    expect(turnOnBtn().onPressed, isNull);
  });

  testWidgets('(e) Turn on with places sets places == true', (tester) async {
    final (container, result) = await _showOffer(
      tester,
      second: false,
      prefs: {'module_places': false},
      interact: (t) async {
        await t.tap(find.byKey(const Key('offer_turn_on')));
      },
    );

    expect(result, isNotNull);
    expect(result!.$1, OfferAnswer.turnOn);
    expect(result.$2, {OfferPart.places});

    final next = applyOfferParts(container.read(appModulesProvider), result.$2);
    expect(next.places, isTrue);
  });

  test(
      'applyOfferParts handles community modes and leaves tracking off unless picked',
      () {
    const off = AppModules(
      community: CommunityMode.off,
      places: false,
      rideTracking: false,
      simple: true,
    );
    final forumsOnly = applyOfferParts(off, {OfferPart.forums});
    expect(forumsOnly.community, CommunityMode.forumsOnly);
    expect(forumsOnly.places, isFalse);
    expect(forumsOnly.rideTracking, isFalse);
    expect(forumsOnly.simple, isTrue);

    final full = applyOfferParts(off, {OfferPart.connect, OfferPart.forums});
    expect(full.community, CommunityMode.full);
  });

  testWidgets('offer 2 fits 320px width at 2.0x text scale in Bangla',
      (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues({
      'module_community': CommunityMode.off.name,
      'module_places': false,
      'module_ride_tracking': false,
    });
    final container = ProviderContainer();
    addTearDown(container.dispose);
    await container.read(appModulesProvider.notifier).loaded.future;

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.build(AppAppearance.defaultAppearance),
          locale: const Locale('bn'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: const TextScaler.linear(2.0),
            ),
            child: child!,
          ),
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () => showDialog<(OfferAnswer, Set<OfferPart>)>(
                    context: context,
                    builder: (_) => const ModuleOfferDialog(second: true),
                  ),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
