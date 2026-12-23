import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/features/indriyo/presentation/widgets/indriyo_mirror_hud.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

/// Nothing analyses the camera, so the real mirror must not claim it does.
void main() {
  testWidgets('outside the demo the HUD claims no detection', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const ProviderScope(
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: IndriyoMirrorHud(currentSpeedKmh: 30)),
      ),
    ));
    await tester.pump();

    expect(find.textContaining('TRACKING'), findsNothing);
    expect(find.textContaining('MONITORING'), findsNothing);
    expect(find.textContaining('FPS'), findsNothing);
    expect(find.text('NO CAMERA SIGNAL'), findsOneWidget);
    expect(find.text('MIRROR ONLY - NO ALERTS'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });
}
