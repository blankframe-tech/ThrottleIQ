import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/theme/app_theme_style.dart';

import 'key_screens.dart';

/// Every key screen in every theme other than Neo (which the golden and
/// text-scale tests already cover), at 1x and 1.3x text. Classic and Retro
/// use wider faces (Space Grotesk, IBM Plex Mono) than Neo's condensed
/// Barlow, so a layout that only just fits in Neo overflows here first.
void main() {
  setUpAll(loadKeyScreenFonts);

  for (final family
      in AppThemeFamily.values.where((f) => f != AppThemeFamily.neo)) {
    for (final brightness in family.fixedBrightness != null
        ? [family.fixedBrightness!]
        : Brightness.values) {
      for (final screen in KeyScreen.values) {
        for (final scale in const [1.0, 1.3]) {
          testWidgets(
              '${family.name} ${brightness.name} ${screen.name} at ${scale}x',
              (tester) async {
            await pumpKeyScreen(tester, screen,
                textScale: scale, brightness: brightness, family: family);
            await tester.pumpWidget(const SizedBox());
            await tester.pump(const Duration(seconds: 30));
          });
        }
      }
    }
  }
}
