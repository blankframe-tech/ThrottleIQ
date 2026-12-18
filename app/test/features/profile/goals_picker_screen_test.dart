import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/core/services/app_modules.dart';
import 'package:throttleiq/core/services/module_offers.dart';
import 'package:throttleiq/core/theme/app_theme.dart';
import 'package:throttleiq/core/theme/theme_style_provider.dart';
import 'package:throttleiq/features/profile/presentation/screens/goals_picker_screen.dart';
import 'package:throttleiq/features/ride/presentation/providers/auto_tracking_provider.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

class _FakeAutoTrackingNotifier extends AutoTrackingNotifier {
  int disableCalls = 0;

  @override
  Future<bool> build() async => false;

  @override
  Future<void> disable() async {
    disableCalls++;
    state = const AsyncValue.data(false);
  }
}

Future<(ProviderContainer, GoRouter, _FakeAutoTrackingNotifier)>
    _pumpGoalsRoute(
  WidgetTester tester, {
  Map<String, Object> prefs = const {},
  bool pushOverHome = true,
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final fakeAutoTracking = _FakeAutoTrackingNotifier();
  final container = ProviderContainer(
    overrides: [
      autoTrackingEnabledProvider.overrideWith(() => fakeAutoTracking),
    ],
  );
  addTearDown(container.dispose);

  final router = GoRouter(
    initialLocation: pushOverHome ? '/home/record' : '/goals',
    routes: [
      GoRoute(
        path: '/home/record',
        builder: (context, _) => Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () => context.push('/goals'),
              child: const Text('push-goals'),
            ),
          ),
        ),
      ),
      GoRoute(
        path: '/home/maintenance',
        builder: (_, __) => const Scaffold(
          body: Center(child: Text('maintenance-home')),
        ),
      ),
      GoRoute(
        path: '/goals',
        builder: (_, __) => const GoalsPickerScreen(),
      ),
    ],
  );

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        theme: AppTheme.build(AppAppearance.defaultAppearance),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();

  if (pushOverHome) {
    await tester.tap(find.text('push-goals'));
    await tester.pumpAndSettle();
  }
  return (container, router, fakeAutoTracking);
}

void main() {
  testWidgets('back button keeps current modules and marks goals done',
      (tester) async {
    final (container, _, _) = await _pumpGoalsRoute(
      tester,
      prefs: {'module_places': false},
    );

    // Pop via AppBar back button.
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    expect(find.text('push-goals'), findsOneWidget);
    expect(container.read(appModulesProvider).places, isFalse);
    final state = await ModuleOffersStore.read();
    expect(state.goalsDoneAt, isNotNull);
    expect(state.stage, 0);
    expect(state.opens, 0);
  });

  testWidgets('submit with no module turned off pops back to caller',
      (tester) async {
    final (container, _, fakeAuto) = await _pumpGoalsRoute(
      tester,
    );

    final submit = find.byKey(const Key('goals_submit'));
    await tester.ensureVisible(submit);
    await tester.pumpAndSettle();
    await tester.tap(submit);
    await tester.pumpAndSettle();

    expect(find.text('push-goals'), findsOneWidget);
    expect(container.read(appModulesProvider).rideTracking, isTrue);
    expect(fakeAuto.disableCalls, 0);
    expect(await ModuleOffersStore.goalsDoneAt(), isNotNull);
  });

  testWidgets('submit turning ride tracking off navigates to maintenance home',
      (tester) async {
    final (container, _, fakeAuto) = await _pumpGoalsRoute(tester);

    final trackingTile = find.byKey(const Key('goal_tracking'));
    await tester.ensureVisible(trackingTile);
    await tester.pumpAndSettle();
    await tester.tap(trackingTile);
    await tester.pumpAndSettle();

    final submit = find.byKey(const Key('goals_submit'));
    await tester.ensureVisible(submit);
    await tester.pumpAndSettle();
    await tester.tap(submit);
    await tester.pumpAndSettle();

    expect(container.read(appModulesProvider).rideTracking, isFalse);
    expect(fakeAuto.disableCalls, 1);
    expect(find.text('maintenance-home'), findsOneWidget);
    expect(find.text('push-goals'), findsNothing);
    expect(await ModuleOffersStore.goalsDoneAt(), isNotNull);
  });

  testWidgets('direct /goals load waits for persisted modules before prefill',
      (tester) async {
    await _pumpGoalsRoute(
      tester,
      pushOverHome: false,
      prefs: {'module_places': false},
    );

    final localTile =
        tester.widget<CheckboxListTile>(find.byKey(const Key('goal_local')));
    expect(localTile.value, isFalse);
  });
}
