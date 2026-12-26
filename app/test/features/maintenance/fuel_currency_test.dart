import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/services/currency.dart';
import 'package:throttleiq/features/maintenance/domain/entities/fuel_log.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_entity.dart';
import 'package:throttleiq/features/maintenance/presentation/providers/maintenance_provider.dart';
import 'package:throttleiq/features/maintenance/presentation/screens/fuel_screen.dart';
import 'package:throttleiq/features/maintenance/presentation/widgets/running_costs_sheet.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

class _Running extends BikeRunningCostNotifier {
  BikeRunningCostEntity? saved;

  @override
  Future<BikeRunningCostEntity> build(String bikeId) async =>
      BikeRunningCostEntity(bikeId: bikeId);

  @override
  Future<void> save({double? fuelPricePerLitre, double? kmPerLitre}) async =>
      saved = BikeRunningCostEntity(
          bikeId: 'b1',
          fuelPricePerLitre: fuelPricePerLitre,
          kmPerLitre: kmPerLitre);
}

class _Configs extends MaintenanceConfigNotifier {
  @override
  Future<List<MaintenanceConfigEntity>> build(String bikeId) async => const [];
}

class _Logs extends MaintenanceNotifier {
  @override
  Future<List<MaintenanceEntity>> build(String bikeId) async => const [];
}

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

  testWidgets('running costs read a decimal comma in the euro price',
      (tester) async {
    final running = _Running();
    await tester.pumpWidget(ProviderScope(
      overrides: [
        currencyProvider.overrideWith((ref) => CurrencyNotifier('EUR')),
        bikeRunningCostProvider.overrideWith(() => running),
        maintenanceConfigProvider.overrideWith(_Configs.new),
        maintenanceProvider.overrideWith(_Logs.new),
        rideCostProvider.overrideWith((ref, key) => null),
      ],
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(body: RunningCostsSheet(bikeId: 'b1')),
      ),
    ));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('fuelPriceField')), '1,659');
    await tester.enterText(find.byKey(const Key('mileageField')), '21,125');
    await tester.tap(find.byIcon(Icons.save_outlined));
    await tester.pumpAndSettle();
    expect(running.saved?.fuelPricePerLitre, 1.659);
    expect(running.saved?.kmPerLitre, 21.125);
  });
}
