import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/features/social/presentation/providers/group_ride_providers.dart';
import 'package:throttleiq/features/social/presentation/widgets/ride_mode_selector.dart';
import 'package:throttleiq/l10n/app_localizations.dart';
import 'package:throttleiq/l10n/app_localizations_en.dart';

void main() {
  testWidgets('a screen reader hears which ride mode is chosen',
      (tester) async {
    final semantics = tester.ensureSemantics();
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(ProviderScope(
      overrides: [currentLiveGroupRideProvider.overrideWithValue(null)],
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: RideModeSelector()),
      ),
    ));
    await tester.pumpAndSettle();

    final l10n = AppLocalizationsEn();
    final solo = find.text(l10n.rideModeSoloLabel);
    final group = find.text(l10n.rideModeGroupLabel);
    expect(tester.getSemantics(solo),
        isSemantics(isButton: true, isSelected: true, hasTapAction: true));
    expect(tester.getSemantics(group),
        isSemantics(isButton: true, isSelected: false));

    await tester.tap(group);
    await tester.pump();
    expect(tester.getSemantics(solo), isSemantics(isSelected: false));
    expect(tester.getSemantics(group), isSemantics(isSelected: true));
    semantics.dispose();
  });
}
