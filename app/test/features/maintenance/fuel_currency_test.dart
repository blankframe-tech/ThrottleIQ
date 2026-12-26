import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/services/currency.dart';
import 'package:throttleiq/features/maintenance/domain/entities/fuel_log.dart';
import 'package:throttleiq/features/maintenance/presentation/screens/fuel_screen.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

void main() {
  final log = FuelLogEntity(
    id: 'f1',
    bikeId: 'b1',
    filledAt: DateTime(2026, 10, 1),
    odometerKm: 12000,
    liters: 6,
    totalCost: 1390.5,
    pricePerLiter: 57.94,
    createdAt: DateTime(2026, 10, 1),
    updatedAt: DateTime(2026, 10, 1),
  );

  Future<void> pump(WidgetTester tester, String currency) =>
      tester.pumpWidget(ProviderScope(
        overrides: [
          currencyProvider.overrideWith((ref) => CurrencyNotifier(currency)),
        ],
        child: MaterialApp(
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: Scaffold(body: FuelLogTile(log: log, onTap: () {})),
        ),
      ));

  testWidgets('a fill-up in pesos', (tester) async {
    await pump(tester, 'PHP');
    expect(find.text('₱1,390.50'), findsOneWidget);
    expect(find.textContaining('₱57.94/'), findsOneWidget);
  });

  testWidgets('a fill-up in taka is unchanged', (tester) async {
    await pump(tester, 'BDT');
    expect(find.text('৳1,391'), findsOneWidget);
    expect(find.textContaining('৳58/'), findsOneWidget);
  });
}
