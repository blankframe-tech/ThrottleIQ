@Timeout(Duration(seconds: 20))
library;

import 'package:firebase_auth/firebase_auth.dart' show User;
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/services/phone_country.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/database/database_helper.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/garage/domain/entities/bike_entity.dart';
import 'package:throttleiq/features/maintenance/domain/calculators/ride_cost_calculator.dart';
import 'package:throttleiq/features/maintenance/data/models/fuel_log_model.dart';
import 'package:throttleiq/features/maintenance/domain/entities/fuel_log.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_entity.dart';
import 'package:throttleiq/features/maintenance/presentation/providers/maintenance_provider.dart';
import 'package:throttleiq/features/maintenance/presentation/widgets/maintenance_settings_section.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

class _User extends Fake implements User {
  @override
  String get uid => 'u1';
}

void main() {
  sqfliteFfiInit();

  group('rideCostProvider (real SQLite)', () {
    late Database db;

    setUp(() async {
      databaseFactory = databaseFactoryFfi;
      db = await databaseFactory.openDatabase(inMemoryDatabasePath);
      await db.execute('PRAGMA foreign_keys = ON');
      await DatabaseHelper.instance.createSchemaForTesting(db);
      DatabaseHelper.overrideDatabaseForTesting(db);
      await db.insert('bikes', {
        'id': 'b1',
        'user_id': 'u1',
        'brand': 'Yamaha',
        'model': 'FZ',
        'created_at': DateTime.now().toIso8601String(),
      });
    });

    tearDown(() async {
      DatabaseHelper.overrideDatabaseForTesting(null);
      await db.close();
    });

    test('combines fuel settings, typical costs and logged costs', () async {
      final c = ProviderContainer();
      addTearDown(c.dispose);
      const key = (
        bikeId: 'b1',
        distanceKm: 10.0,
        movingSeconds: null,
        durationSeconds: null,
      );
      // Keep the family alive while its sources load.
      final sub = c.listen(rideCostProvider(key), (_, __) {});
      addTearDown(sub.close);

      await c
          .read(bikeRunningCostProvider('b1').notifier)
          .save(fuelPricePerLitre: 130, kmPerLitre: 40); // 3.25/km

      final configs = await c.read(maintenanceConfigProvider('b1').future);
      final chain =
          configs.firstWhere((x) => x.serviceType == ServiceType.chain);
      await c.read(maintenanceConfigProvider('b1').notifier).updateSingleConfig(
          chain.copyWith(intervalKm: 600, typicalCost: 300)); // 300/600 = .5

      // Oil has a typical cost but a logged actual cost wins.
      final oil =
          configs.firstWhere((x) => x.serviceType == ServiceType.oilChange);
      await c.read(maintenanceConfigProvider('b1').notifier).updateSingleConfig(
          oil.copyWith(intervalKm: 1500, typicalCost: 9999));
      await c.read(maintenanceProvider('b1').notifier).addLog(
            bikeId: 'b1',
            serviceType: ServiceType.oilChange,
            date: DateTime.now(),
            odometerKm: 1000,
            cost: 1500, // 1500/1500 = 1/km
          );

      await c.read(maintenanceConfigProvider('b1').future);
      await c.read(maintenanceProvider('b1').future);
      await c.read(effectiveRunningCostProvider('b1').future);

      final b = c.read(rideCostProvider(key))!;
      final byType = {for (final l in b.lines) l.serviceType: l};
      expect(byType[ServiceType.fuel]!.cost, closeTo(32.5, 1e-9));
      expect(byType[ServiceType.oilChange]!.source, CostSource.history);
      expect(byType[ServiceType.oilChange]!.cost, closeTo(10, 1e-9));
      expect(byType[ServiceType.chain]!.cost, closeTo(5, 1e-9));
      expect(b.total, closeTo(47.5, 1e-9));

      // A ride's timing with no riding history to compare against: fuel
      // stays flat rather than guessing.
      const ride = (
        bikeId: 'b1',
        distanceKm: 10.0,
        movingSeconds: 1200,
        durationSeconds: 2400,
      );
      final rideSub = c.listen(rideCostProvider(ride), (_, __) {});
      addTearDown(rideSub.close);
      await c.read(bikeUsageProvider('b1').future);
      final r = c.read(rideCostProvider(ride))!;
      expect(r.fuelFactor, 1.0);
      expect(r.total, closeTo(47.5, 1e-9));

      // Persisted: a fresh container reads the same fuel settings back.
      final c2 = ProviderContainer();
      addTearDown(c2.dispose);
      final running = await c2.read(bikeRunningCostProvider('b1').future);
      expect(running.fuelPricePerLitre, 130);
      expect(running.kmPerLitre, 40);
    });

    test('fill-ups stand in for a price and mileage never typed', () async {
      final now = DateTime.now();
      Future<void> fill(int daysAgo, double odo, double litres, double price) {
        final at = now.subtract(Duration(days: daysAgo));
        return db.insert(
            'fuel_logs',
            FuelLogModel.toMap(FuelLogEntity(
              id: 'f$daysAgo',
              bikeId: 'b1',
              filledAt: at,
              odometerKm: odo,
              liters: litres,
              totalCost: litres * price,
              pricePerLiter: price,
              createdAt: at,
              updatedAt: at,
            )));
      }

      await fill(300, 10000, 5, 120);
      await fill(2, 10200, 5, 130); // 40 km/L, latest price 130
      await db.update('bikes', {'odometer_km': 16000});
      await db.insert('maintenance_logs', {
        'id': 'm1',
        'bike_id': 'b1',
        'service_type': ServiceType.oilChange.name,
        'date': now.subtract(const Duration(days: 200)).toIso8601String(),
        'odometer_km': 12000,
        'cost': 12000,
        'created_at': now.toIso8601String(),
      });

      final c = ProviderContainer(
          overrides: [currentUserProvider.overrideWithValue(_User())]);
      addTearDown(c.dispose);
      final sub = c.listen(effectiveRunningCostProvider('b1'), (_, __) {});
      addTearDown(sub.close);
      final running = await c.read(effectiveRunningCostProvider('b1').future);
      expect(running.fuelPricePerLitre, 130);
      expect(running.kmPerLitre, closeTo(40, 1e-9));

      final money = await c.read(maintenanceMoneyProvider('b1').future);
      expect(money.fuelPerKm, closeTo(3.25, 1e-9));
      // No recorded rides: ৳12,000 over the odometer's 6,000 km.
      expect(money.maintenancePerKm, closeTo(2, 1e-9));

      // Typed values win, and the form still sees only those.
      await c
          .read(bikeRunningCostProvider('b1').notifier)
          .save(fuelPricePerLitre: 125);
      final typed = await c.read(effectiveRunningCostProvider('b1').future);
      expect(typed.fuelPricePerLitre, 125);
      expect(typed.kmPerLitre, closeTo(40, 1e-9));
      expect((await c.read(bikeRunningCostProvider('b1').future)).kmPerLitre,
          isNull);
    });
  });

  testWidgets('settings section lists every configuration action',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final bike = BikeEntity(
      id: 'b1',
      userId: 'u1',
      brand: 'Yamaha',
      model: 'FZ',
      createdAt: DateTime(2026),
    );
    await tester.pumpWidget(ProviderScope(
      overrides: [
        rideCostProvider.overrideWith((ref, key) => null),
        phoneCountryProvider.overrideWith((ref) => 'BD'),
      ],
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: SingleChildScrollView(
              child: MaintenanceSettingsSection(bike: bike)),
        ),
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text('MAINTENANCE SETTINGS'), findsOneWidget);
    expect(find.text('Running costs'), findsOneWidget);
    expect(find.text('Customize checks'), findsOneWidget);
    expect(find.text('Sync odometer'), findsOneWidget);
    expect(find.text('Reset service log'), findsOneWidget);
    expect(find.text('Distance units'), findsOneWidget);

    // km/mi toggle persists through the provider.
    await tester.tap(find.text('mi'));
    await tester.pumpAndSettle();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('maintenance_imperial_units'), isTrue);

    // So does the currency.
    await tester.ensureVisible(find.text('Currency: BDT (৳)'));
    await tester.tap(find.text('Currency: BDT (৳)'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('currency_AED')));
    await tester.pumpAndSettle();
    expect(find.text('Currency: AED'), findsOneWidget);
    expect(prefs.getString('currency'), 'AED');
  });
}
