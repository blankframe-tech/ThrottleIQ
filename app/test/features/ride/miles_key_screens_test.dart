import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/maintenance/presentation/providers/maintenance_provider.dart';

import '../../key_screens.dart';

/// With miles on, a whole screen shows miles and not one km.
void main() {
  setUpAll(loadKeyScreenFonts);

  for (final screen in [
    KeyScreen.cockpit,
    KeyScreen.cockpitPaused,
    KeyScreen.rideSummary,
    KeyScreen.maintenance,
    KeyScreen.garage,
  ]) {
    testWidgets(screen.name, (tester) async {
      await pumpKeyScreen(tester, screen);
      final container = ProviderScope.containerOf(
          tester.element(find.byType(Scaffold).first));
      await container.read(maintenanceImperialProvider.notifier).set(true);
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      List<String> shown(String unit) => [
            for (final e in find
                .textContaining(RegExp(unit),
                    findRichText: true, skipOffstage: false)
                .evaluate())
              e.widget.toString()
          ];
      expect(shown(r'\bkm\b'), isEmpty);
      expect(shown(r'\b(mi|mph)\b'), isNotEmpty);

      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 30));
    });
  }
}
