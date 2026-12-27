import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/core/services/phone_country.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/auth/presentation/screens/onboarding_screen.dart';
import 'package:throttleiq/l10n/app_localizations.dart';
import 'package:throttleiq/l10n/app_localizations_bn.dart';
import 'package:throttleiq/l10n/app_localizations_en.dart';

class _Auth extends StateNotifier<AsyncValue<void>> implements AuthNotifier {
  _Auth(this.error) : super(const AsyncValue.data(null));

  final Object? error;
  int claims = 0;

  @override
  Future<void> claimUsername(String username) async {
    claims++;
    if (error != null) throw error!;
  }

  @override
  Future<void> updateDisplayName(String name) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The two setup forms before the feature tour: name, then first bike.
void main() {
  final en = AppLocalizationsEn();

  Future<_Auth> pump(WidgetTester tester,
      {int step = 0,
      Object? error,
      Locale locale = const Locale('en'),
      String? country}) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(390, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final auth = _Auth(error);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        phoneCountryProvider.overrideWith((ref) async => country),
        currentUserProvider.overrideWithValue(null),
        authNotifierProvider.overrideWith((ref) => auth),
      ],
      child: MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: OnboardingScreen(initialStep: step),
      ),
    ));
    await tester.pumpAndSettle();
    return auth;
  }

  Future<void> submitName(WidgetTester tester, String name) async {
    await tester.enterText(find.byType(TextFormField).at(0), name);
    await tester.enterText(find.byType(TextFormField).at(1), 'demo_rider');
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
  }

  testWidgets('a name of only spaces is refused', (tester) async {
    final auth = await pump(tester);
    await submitName(tester, '   ');
    expect(find.text(en.nameRequired), findsOneWidget);
    expect(auth.claims, 0);
  });

  for (final (error, text) in [
    (
      FirebaseException(plugin: 'cloud_firestore', code: 'unavailable'),
      AppLocalizationsBn().errOffline
    ),
    (
      FirebaseAuthException(code: 'network-request-failed'),
      AppLocalizationsBn().authNetworkFailed
    ),
  ]) {
    testWidgets('offline (${error.plugin}): a plain message in Bangla',
        (tester) async {
      await pump(tester, error: error, locale: const Locale('bn'));
      await submitName(tester, 'Demo');
      expect(find.text(text), findsOneWidget);
      expect(find.textContaining(error.code), findsNothing);
    });
  }

  testWidgets('a year or cc that would be dropped is flagged instead',
      (tester) async {
    await pump(tester, step: 1);
    // Brand, model, year, cc.
    final fields = find.byType(EditableText);
    expect(fields, findsNWidgets(4));
    await tester.enterText(fields.at(0), 'Bajaj');
    await tester.enterText(fields.at(1), 'Pulsar 150');
    await tester.enterText(fields.at(2), '20223');
    await tester.enterText(fields.at(3), '150cc');
    await tester.ensureVisible(find.byType(ElevatedButton));
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
    expect(find.text(en.invalidNumber), findsNWidgets(2));

    // Both stay optional.
    await tester.enterText(fields.at(2), '');
    await tester.enterText(fields.at(3), '');
    await tester.pumpAndSettle();
    expect(tester.state<FormState>(find.byType(Form)).validate(), isTrue);
  });

  testWidgets('first bike step shows local brand suggestions first',
      (tester) async {
    await pump(tester, step: 1, country: 'DE');
    final brandField = find.byType(EditableText).at(0);
    await tester.tap(brandField);
    await tester.pumpAndSettle();
    expect(find.text('BMW'), findsOneWidget);
    expect(find.text('KTM'), findsOneWidget);
  });
}
