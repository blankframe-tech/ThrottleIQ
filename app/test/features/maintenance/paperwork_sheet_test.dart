import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/theme/theme_style_provider.dart';
import 'package:throttleiq/core/theme/app_theme.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_profile.dart';
import 'package:throttleiq/features/maintenance/presentation/providers/maintenance_provider.dart';
import 'package:throttleiq/features/maintenance/presentation/widgets/paperwork_card.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

/// SMOKE-4: the theme's full-width buttons must not break the sheet's Save.
void main() {
  testWidgets('Save lays out under the app theme and saves', (tester) async {
    final notifier = _Paperwork();
    final paper = PaperworkEntity(
      bikeId: 'b1',
      kind: PaperworkKind.taxToken,
      expiresOn: DateTime(2027, 6, 1),
    );
    await tester.pumpWidget(ProviderScope(
      overrides: [paperworkProvider.overrideWith(() => notifier)],
      child: MaterialApp(
        theme: AppTheme.build(const AppAppearance()),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(body: PaperworkSheet(bikeId: 'b1', existing: paper)),
      ),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(notifier.saved, paper);
  });
}

class _Paperwork extends PaperworkNotifier {
  PaperworkEntity? saved;
  @override
  Future<List<PaperworkEntity>> build(String bikeId) async => const [];
  @override
  Future<void> upsert(PaperworkEntity p) async => saved = p;
}
