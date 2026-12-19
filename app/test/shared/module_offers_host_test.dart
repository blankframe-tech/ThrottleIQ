import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/core/services/app_modules.dart';
import 'package:throttleiq/core/services/module_offers.dart';
import 'package:throttleiq/core/theme/app_theme.dart';
import 'package:throttleiq/core/theme/theme_style_provider.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/ride/presentation/providers/ride_recording_provider.dart';
import 'package:throttleiq/l10n/app_localizations.dart';
import 'package:throttleiq/l10n/app_localizations_en.dart';
import 'package:throttleiq/shared/widgets/module_offers_host.dart';

final _en = AppLocalizationsEn();

class _FakeUser extends Fake implements User {
  @override
  String get uid => 'u1';
}

class _FakeRecorder extends StateNotifier<RideRecordingState>
    implements RideRecordingNotifier {
  _FakeRecorder(super.state);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<ProviderContainer> _pumpHost(
  WidgetTester tester, {
  required Map<String, Object> prefs,
  required DateTime now,
  RecordingStatus recordingStatus = RecordingStatus.idle,
  Future<int> Function(String uid, DateTime from)? countRides,
  DateTime Function()? clock,
  ValueNotifier<int>? remount,
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  ModuleOffersHost.resetSessionForTesting();
  final container = ProviderContainer(
    overrides: [
      currentUserProvider.overrideWithValue(_FakeUser()),
      rideRecordingProvider.overrideWith(
        (_) => _FakeRecorder(RideRecordingState(status: recordingStatus)),
      ),
    ],
  );
  addTearDown(container.dispose);

  final router = GoRouter(
    initialLocation: '/home/record',
    routes: [
      GoRoute(
        path: '/home/record',
        builder: (_, __) => ValueListenableBuilder<int>(
          valueListenable: remount ?? ValueNotifier(0),
          // A new key is a new host State, as when the app shell rebuilds.
          builder: (_, gen, __) => ModuleOffersHost(
            key: ValueKey(gen),
            now: clock ?? () => now,
            countRides: countRides ?? (_, __) async => 0,
            child: const Scaffold(body: Center(child: Text('home'))),
          ),
        ),
      ),
      GoRoute(
        path: '/goals',
        builder: (_, __) => const Scaffold(body: Center(child: Text('goals'))),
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
  return container;
}

void main() {
  final baseNow = DateTime.utc(2026, 12, 19, 10);

  testWidgets('(a) no done_at pushes /goals', (tester) async {
    await _pumpHost(tester, prefs: {}, now: baseNow);
    expect(find.text('goals'), findsOneWidget);
  });

  testWidgets('a remounted host does not stack a second /goals (#322)',
      (tester) async {
    final remount = ValueNotifier(0);
    await _pumpHost(tester, prefs: {}, now: baseNow, remount: remount);
    expect(find.text('goals'), findsOneWidget);

    remount.value++;
    await tester.pumpAndSettle();
    remount.value++;
    await tester.pumpAndSettle();

    GoRouter.of(tester.element(find.text('goals'))).pop();
    await tester.pumpAndSettle();
    expect(find.text('goals'), findsNothing);
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('leaving /goals with go() does not leave the host stuck busy',
      (tester) async {
    var currentNow = baseNow;
    await _pumpHost(tester, prefs: {}, now: baseNow, clock: () => currentNow);
    expect(find.text('goals'), findsOneWidget);

    // The picker turned a module off: it saves and leaves with go(), which
    // never completes the host's push() future.
    await ModuleOffersStore.markGoalsDone(currentNow);
    GoRouter.of(tester.element(find.text('goals'))).go('/home/record');
    await tester.pumpAndSettle();

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    currentNow = currentNow.add(const Duration(minutes: 31));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect((await ModuleOffersStore.read()).opens, 1);
  });

  testWidgets('(b) done_at 8 days ago with places off shows offer 1 dialog',
      (tester) async {
    await _pumpHost(
      tester,
      now: baseNow,
      prefs: {
        'module_places': false,
        ModuleOffersStore.goalsDoneAtKey:
            baseNow.subtract(const Duration(days: 8)).millisecondsSinceEpoch,
        ModuleOffersStore.offerStageKey: 0,
        ModuleOffersStore.openCountKey: 0,
      },
    );

    expect(find.text(_en.offerTitle1), findsOneWidget);
    expect(find.text(_en.offerNotNow), findsOneWidget);
    expect(find.text(_en.offerTurnOn), findsOneWidget);
  });

  testWidgets('(c) everything on shows no dialog and sets stage 2',
      (tester) async {
    await _pumpHost(
      tester,
      now: baseNow,
      prefs: {
        ModuleOffersStore.goalsDoneAtKey:
            baseNow.subtract(const Duration(days: 8)).millisecondsSinceEpoch,
        ModuleOffersStore.offerStageKey: 0,
        ModuleOffersStore.openCountKey: 0,
      },
    );

    expect(find.text(_en.offerTitle1), findsNothing);
    expect(find.text(_en.offerTitle2), findsNothing);
    final state = await ModuleOffersStore.read();
    expect(state.stage, 2);
  });

  testWidgets('(d) simple mode shows nothing and sets stage 2', (tester) async {
    await _pumpHost(
      tester,
      now: baseNow,
      prefs: {'module_simple': true},
    );

    expect(find.text('goals'), findsNothing);
    expect(find.text(_en.offerTitle1), findsNothing);
    final state = await ModuleOffersStore.read();
    expect(state.stage, 2);
    expect(state.goalsDoneAt, isNotNull);
  });

  testWidgets('(e) active recording shows nothing and leaves opens unchanged',
      (tester) async {
    await _pumpHost(
      tester,
      now: baseNow,
      recordingStatus: RecordingStatus.active,
      prefs: {
        'module_places': false,
        ModuleOffersStore.goalsDoneAtKey:
            baseNow.subtract(const Duration(days: 8)).millisecondsSinceEpoch,
        ModuleOffersStore.offerStageKey: 0,
        ModuleOffersStore.openCountKey: 3,
      },
    );

    expect(find.text(_en.offerTitle1), findsNothing);
    final state = await ModuleOffersStore.read();
    expect(state.opens, 3);
  });

  testWidgets('offer 1 Turn on enables places, shows snackbar, sets stage 1',
      (tester) async {
    final container = await _pumpHost(
      tester,
      now: baseNow,
      prefs: {
        'module_places': false,
        ModuleOffersStore.goalsDoneAtKey:
            baseNow.subtract(const Duration(days: 8)).millisecondsSinceEpoch,
        ModuleOffersStore.offerStageKey: 0,
        ModuleOffersStore.openCountKey: 0,
      },
    );

    await tester.tap(find.byKey(const Key('offer_turn_on')));
    await tester.pumpAndSettle();

    expect(container.read(appModulesProvider).places, isTrue);
    expect(find.text(_en.modulesUpdatedSnack), findsOneWidget);
    final state = await ModuleOffersStore.read();
    expect(state.stage, 1);
    expect(state.offer1AnsweredAt, baseNow);
  });

  testWidgets('offer 2 dismissed snoozes for 7 days and keeps stage 1',
      (tester) async {
    await _pumpHost(
      tester,
      now: baseNow,
      prefs: {
        'module_places': false,
        ModuleOffersStore.goalsDoneAtKey:
            baseNow.subtract(const Duration(days: 31)).millisecondsSinceEpoch,
        ModuleOffersStore.offerStageKey: 1,
        ModuleOffersStore.offer1AnsweredAtKey:
            baseNow.subtract(const Duration(days: 8)).millisecondsSinceEpoch,
        ModuleOffersStore.openCountKey: 10,
      },
    );

    expect(find.text(_en.offerTitle2), findsOneWidget);
    // Dismiss by tapping outside barrier.
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    final state = await ModuleOffersStore.read();
    expect(state.stage, 1);
    expect(state.snoozeUntil, baseNow.add(kSnooze));
  });

  testWidgets('lifecycle resume counts an open only after kOpenGap',
      (tester) async {
    var currentNow = baseNow;
    await _pumpHost(
      tester,
      now: baseNow,
      clock: () => currentNow,
      prefs: {
        'module_places': false,
        ModuleOffersStore.goalsDoneAtKey:
            baseNow.subtract(const Duration(days: 1)).millisecondsSinceEpoch,
        ModuleOffersStore.offerStageKey: 0,
        ModuleOffersStore.openCountKey: 0,
      },
    );

    // Initial open counted once.
    expect((await ModuleOffersStore.read()).opens, 1);

    // Short background (29 min) does not count.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    currentNow = currentNow.add(const Duration(minutes: 29));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect((await ModuleOffersStore.read()).opens, 1);

    // Background >= 30 min counts as a new open.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    currentNow = currentNow.add(const Duration(minutes: 30));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    currentNow = currentNow.add(const Duration(minutes: 5));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect((await ModuleOffersStore.read()).opens, 2);
  });

  testWidgets('offer 1 Not now advances to stage 1 without changing modules',
      (tester) async {
    final container = await _pumpHost(
      tester,
      now: baseNow,
      prefs: {
        'module_places': false,
        ModuleOffersStore.goalsDoneAtKey:
            baseNow.subtract(const Duration(days: 8)).millisecondsSinceEpoch,
        ModuleOffersStore.offerStageKey: 0,
        ModuleOffersStore.openCountKey: 0,
      },
    );

    await tester.tap(find.byKey(const Key('offer_not_now')));
    await tester.pumpAndSettle();

    expect(container.read(appModulesProvider).places, isFalse);
    final state = await ModuleOffersStore.read();
    expect(state.stage, 1);
    expect(state.offer1AnsweredAt, baseNow);
  });

  testWidgets('offer 2 Dont ask again sets stage 2', (tester) async {
    await _pumpHost(
      tester,
      now: baseNow,
      prefs: {
        'module_places': false,
        ModuleOffersStore.goalsDoneAtKey:
            baseNow.subtract(const Duration(days: 31)).millisecondsSinceEpoch,
        ModuleOffersStore.offerStageKey: 1,
        ModuleOffersStore.offer1AnsweredAtKey:
            baseNow.subtract(const Duration(days: 8)).millisecondsSinceEpoch,
        ModuleOffersStore.openCountKey: 10,
      },
    );

    await tester.tap(find.byKey(const Key('offer_dont_ask')));
    await tester.pumpAndSettle();

    final state = await ModuleOffersStore.read();
    expect(state.stage, 2);
    expect(state.snoozeUntil, isNull);
  });

  testWidgets('offer 2 Remind me in a week snoozes 7 days at stage 1',
      (tester) async {
    await _pumpHost(
      tester,
      now: baseNow,
      prefs: {
        'module_places': false,
        ModuleOffersStore.goalsDoneAtKey:
            baseNow.subtract(const Duration(days: 31)).millisecondsSinceEpoch,
        ModuleOffersStore.offerStageKey: 1,
        ModuleOffersStore.offer1AnsweredAtKey:
            baseNow.subtract(const Duration(days: 8)).millisecondsSinceEpoch,
        ModuleOffersStore.openCountKey: 10,
      },
    );

    await tester.tap(find.byKey(const Key('offer_remind_week')));
    await tester.pumpAndSettle();

    final state = await ModuleOffersStore.read();
    expect(state.stage, 1);
    expect(state.snoozeUntil, baseNow.add(kSnooze));
  });

  testWidgets('null currentUser skips counting opens and shows no offer',
      (tester) async {
    SharedPreferences.setMockInitialValues({
      'module_places': false,
      ModuleOffersStore.goalsDoneAtKey:
          baseNow.subtract(const Duration(days: 8)).millisecondsSinceEpoch,
      ModuleOffersStore.offerStageKey: 0,
      ModuleOffersStore.openCountKey: 2,
    });
    final container = ProviderContainer(
      overrides: [
        currentUserProvider.overrideWithValue(null),
        rideRecordingProvider.overrideWith(
          (_) => _FakeRecorder(
            const RideRecordingState(status: RecordingStatus.idle),
          ),
        ),
      ],
    );
    addTearDown(container.dispose);

    final router = GoRouter(
      initialLocation: '/home/record',
      routes: [
        GoRoute(
          path: '/home/record',
          builder: (_, __) => ModuleOffersHost(
            now: () => baseNow,
            countRides: (_, __) async => 0,
            child: const Scaffold(body: Center(child: Text('home'))),
          ),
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

    expect(find.text(_en.offerTitle1), findsNothing);
    expect((await ModuleOffersStore.read()).opens, 2);
  });
}
