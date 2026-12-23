import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/theme/app_theme.dart';
import 'package:throttleiq/core/theme/theme_style_provider.dart';
import 'package:throttleiq/features/ride/presentation/widgets/ride_event_tiles.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

import '../../key_screens.dart';

void main() {
  setUpAll(loadKeyScreenFonts);

  testWidgets('the three event labels are whole on a 360 dp phone',
      (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.build(const AppAppearance()),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: RideEventTiles(hardBrakes: 0, rapidAccels: 1, highJerks: 2),
          ),
        ),
      ),
    ));

    for (final label in ['hard brakes', 'rapid accel', 'high jerk']) {
      final text = tester.renderObject<RenderParagraph>(find.text(label));
      expect(text.didExceedMaxLines, isFalse, reason: label);
    }
    expect(tester.takeException(), isNull);
  });
}
