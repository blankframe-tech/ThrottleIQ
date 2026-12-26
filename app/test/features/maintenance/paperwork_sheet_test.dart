import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/services/phone_country.dart';
import 'package:throttleiq/core/theme/theme_style_provider.dart';
import 'package:throttleiq/core/theme/app_theme.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_profile.dart';
import 'package:throttleiq/features/maintenance/presentation/maintenance_l10n.dart';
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
      overrides: [
        paperworkProvider.overrideWith(() => notifier),
        phoneCountryProvider.overrideWith((ref) => 'BD'),
      ],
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

  Future<void> openSheet(WidgetTester tester, Future<String?> country) async {
    await tester.pumpWidget(ProviderScope(
      overrides: [
        paperworkProvider.overrideWith(_Paperwork.new),
        phoneCountryProvider.overrideWith((ref) => country),
      ],
      child: MaterialApp(
        theme: AppTheme.build(const AppAppearance()),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const Scaffold(body: PaperworkCard(bikeId: 'b1')),
      ),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
  }

  String selected(WidgetTester tester) => (tester
          .widgetList<ChoiceChip>(find.byType(ChoiceChip))
          .singleWhere((c) => c.selected)
          .label as Text)
      .data!;

  testWidgets('Bangladesh, or no known country, keeps its paper names',
      (tester) async {
    for (final country in ['BD', null]) {
      await openSheet(tester, Future.value(country));
      expect(find.textContaining('your tax token'), findsOneWidget);
      expect(find.text('Fitness certificate'), findsOneWidget);
      expect(selected(tester), 'Tax token');
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('another country gets names riders there know', (tester) async {
    await openSheet(tester, Future.value('PH'));
    expect(find.textContaining('your road tax'), findsOneWidget);
    expect(find.text('Road tax'), findsOneWidget);
    expect(find.text('Vehicle inspection'), findsOneWidget);
    expect(find.textContaining('ax token'), findsNothing);
    expect(selected(tester), 'Insurance');
  });

  testWidgets('no paper names while the country loads', (tester) async {
    await openSheet(tester, Completer<String?>().future);
    expect(find.textContaining('to be reminded'), findsNothing);
  });

  // The reminder's text takes its name from here.
  test('a reminder names the paper by country', () async {
    final en = lookupAppLocalizations(const Locale('en'));
    expect(paperworkLabel(PaperworkKind.taxToken, en, 'PH'), 'Road tax');
    expect(paperworkLabel(PaperworkKind.taxToken, en, 'BD'), 'Tax token');
    final bn = lookupAppLocalizations(const Locale('bn'));
    for (final k in PaperworkKind.values) {
      expect(paperworkLabel(k, bn, 'PH'), paperworkLabel(k, bn, 'BD'));
    }
  });
}

class _Paperwork extends PaperworkNotifier {
  PaperworkEntity? saved;
  @override
  Future<List<PaperworkEntity>> build(String bikeId) async => const [];
  @override
  Future<void> upsert(PaperworkEntity p) async => saved = p;
}
