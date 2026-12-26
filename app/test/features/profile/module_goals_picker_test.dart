import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/core/services/app_modules.dart';
import 'package:throttleiq/core/services/module_offers.dart';
import 'package:throttleiq/core/theme/app_theme.dart';
import 'package:throttleiq/core/theme/theme_style_provider.dart';
import 'package:throttleiq/features/profile/presentation/widgets/module_goals_picker.dart';
import 'package:throttleiq/l10n/app_localizations.dart';
import 'package:throttleiq/l10n/app_localizations_en.dart';

final _en = AppLocalizationsEn();

Widget _wrap({
  required Widget child,
  Locale locale = const Locale('en'),
  double textScale = 1.0,
}) {
  return MaterialApp(
    theme: AppTheme.build(AppAppearance.defaultAppearance),
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    builder: (context, inner) => MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler.linear(textScale),
      ),
      child: inner!,
    ),
    home: Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(child: child),
      ),
    ),
  );
}

CheckboxListTile _tile(WidgetTester tester, String key) =>
    tester.widget<CheckboxListTile>(find.byKey(Key(key)));

Future<void> _tapKey(WidgetTester tester, String key) async {
  final finder = find.byKey(Key(key));
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('(a) default modules shows 6 ticked, Maintenance+Family disabled',
      (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: _wrap(child: ModuleGoalsPicker(onSubmit: (_) {})),
      ),
    );
    await tester.pumpAndSettle();

    for (final k in [
      'goal_tracking',
      'goal_maintenance',
      'goal_family',
      'goal_connect',
      'goal_help',
      'goal_local',
    ]) {
      expect(_tile(tester, k).value, isTrue, reason: k);
    }
    expect(_tile(tester, 'goal_maintenance').onChanged, isNull);
    expect(_tile(tester, 'goal_family').onChanged, isNull);
    // Connect implies Help, so Help is disabled while Connect is ticked.
    expect(_tile(tester, 'goal_help').onChanged, isNull);
    expect(_tile(tester, 'goal_tracking').onChanged, isNotNull);
    expect(_tile(tester, 'goal_connect').onChanged, isNotNull);
    expect(_tile(tester, 'goal_local').onChanged, isNotNull);
  });

  testWidgets('family sharing is not promised: needs tracking and a password',
      (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: _wrap(child: ModuleGoalsPicker(onSubmit: (_) {})),
      ),
    );
    await tester.pumpAndSettle();

    // Maintenance only.
    expect(find.text(_en.goalAlwaysIncluded), findsOneWidget);
    expect(_en.goalFamilyDesc,
        contains('${_en.settingsTitle} > ${_en.advancedSettingsTitle}'));
    await _tapKey(tester, 'goal_tracking');
    expect(_tile(tester, 'goal_family').value, isFalse);
  });

  testWidgets('(b) untick Connect enables Help', (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: _wrap(child: ModuleGoalsPicker(onSubmit: (_) {})),
      ),
    );
    await tester.pumpAndSettle();

    await _tapKey(tester, 'goal_connect');
    expect(_tile(tester, 'goal_connect').value, isFalse);
    expect(_tile(tester, 'goal_help').value, isTrue);
    expect(_tile(tester, 'goal_help').onChanged, isNotNull);
  });

  testWidgets('(c) untick all 4 changes CTA to maintenance only',
      (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: _wrap(child: ModuleGoalsPicker(onSubmit: (_) {})),
      ),
    );
    await tester.pumpAndSettle();

    await _tapKey(tester, 'goal_tracking');
    await _tapKey(tester, 'goal_connect');
    await _tapKey(tester, 'goal_help');
    await _tapKey(tester, 'goal_local');

    expect(find.text(_en.goalsContinueMaintenanceOnly), findsOneWidget);
  });

  testWidgets('(d) submit with Local off saves places=false and done_at',
      (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: _wrap(
          child: Consumer(
            builder: (context, ref, _) => ModuleGoalsPicker(
              onSubmit: (goals) => saveModuleGoals(ref, goals),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await _tapKey(tester, 'goal_local');
    await _tapKey(tester, 'goals_submit');

    expect(container.read(appModulesProvider).places, isFalse);
    expect(await ModuleOffersStore.goalsDoneAt(), isNotNull);
  });

  testWidgets('(e) starts from forumsOnly with Connect unticked, Help ticked',
      (tester) async {
    SharedPreferences.setMockInitialValues({
      'module_community': CommunityMode.forumsOnly.name,
    });
    final container = ProviderContainer();
    addTearDown(container.dispose);
    await container.read(appModulesProvider.notifier).loaded.future;

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: _wrap(child: ModuleGoalsPicker(onSubmit: (_) {})),
      ),
    );
    await tester.pumpAndSettle();

    expect(_tile(tester, 'goal_connect').value, isFalse);
    expect(_tile(tester, 'goal_help').value, isTrue);
    expect(_tile(tester, 'goal_help').onChanged, isNotNull);
  });

  for (final locale in const [Locale('en'), Locale('bn')]) {
    testWidgets('no overflow at 2.0x text scale (${locale.languageCode})',
        (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final container = ProviderContainer();
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: _wrap(
            locale: locale,
            textScale: 2.0,
            child: ModuleGoalsPicker(onSubmit: (_) {}),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
