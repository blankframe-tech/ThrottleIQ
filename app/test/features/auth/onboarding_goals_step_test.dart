import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/core/services/app_modules.dart';
import 'package:throttleiq/core/theme/app_theme.dart';
import 'package:throttleiq/core/theme/theme_style_provider.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/auth/presentation/screens/onboarding_manifest.dart';
import 'package:throttleiq/features/auth/presentation/screens/onboarding_screen.dart';
import 'package:throttleiq/features/ride/presentation/providers/jam_label_provider.dart';
import 'package:throttleiq/l10n/app_localizations.dart';
import 'package:throttleiq/l10n/app_localizations_en.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('unticking Local at step 2 hides Places slide in the tour',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentUserProvider.overrideWith((ref) => null),
          canLabelJamsProvider.overrideWith((ref) => false),
        ],
        child: MaterialApp(
          theme: AppTheme.build(AppAppearance.defaultAppearance),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: true),
            child: child!,
          ),
          home: const OnboardingScreen(initialStep: 2),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final en = AppLocalizationsEn();
    final localTile = find.byKey(const Key('goal_local'));
    await tester.ensureVisible(localTile);
    await tester.pumpAndSettle();
    await tester.tap(localTile);
    await tester.pumpAndSettle();

    final submit = find.byKey(const Key('goals_submit'));
    await tester.ensureVisible(submit);
    await tester.pumpAndSettle();
    await tester.tap(submit);
    await tester.pumpAndSettle();

    final expectedSlides = onboardingSlides(
      en,
      modules: const AppModules(places: false),
    );
    expect(
      find.text(en.tourStepCounter(1, expectedSlides.length)),
      findsWidgets,
    );
    expect(
      expectedSlides.any((s) => s.tab == TourTab.places),
      isFalse,
    );
    expect(find.text(en.tourPlacesTitle), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
