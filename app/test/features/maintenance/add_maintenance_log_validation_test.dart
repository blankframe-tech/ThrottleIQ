import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/core/services/currency.dart';
import 'package:throttleiq/features/garage/domain/entities/bike_entity.dart';
import 'package:throttleiq/features/garage/presentation/providers/garage_provider.dart';
import 'package:throttleiq/features/maintenance/domain/calculators/maintenance_money.dart';
import 'package:throttleiq/features/maintenance/domain/calculators/riding_conditions.dart';
import 'package:throttleiq/features/maintenance/domain/catalog/schedule_templates.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_entity.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_profile.dart';
import 'package:throttleiq/features/maintenance/domain/entities/service_visit.dart';
import 'package:throttleiq/features/maintenance/presentation/providers/maintenance_provider.dart';
import 'package:throttleiq/features/maintenance/presentation/screens/add_maintenance_log_screen.dart';
import 'package:throttleiq/features/maintenance/presentation/widgets/maintenance_check_row.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

/// issues §101.R2: the visit form rejects negative / NaN / Infinity numbers,
/// and a save that throws re-enables the button instead of leaving it stuck.
void main() {
  final now = DateTime.now();
  final bike = BikeEntity(
    id: 'b1',
    userId: 'u1',
    brand: 'Bajaj',
    model: 'Pulsar 150',
    odometerKm: 12000,
    totalDistanceM: 1500 * 1000,
    createdAt: DateTime(2025, 1, 1),
  );
  final configs = configsFromTemplate(
      bikeId: 'b1', template: templateById('bajaj_pulsar_150'));

  late _Logs logsNotifier;
  late _Profile profileNotifier;

  Future<void> pump(WidgetTester tester,
      {bool throwOnSave = false,
      bool imperial = false,
      String currency = 'BDT',
      List<MaintenanceEntity> logs = const [],
      String? visitId}) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(400, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    logsNotifier = _Logs(throwOnSave: throwOnSave, logs: logs);
    profileNotifier = _Profile(MaintenanceProfileEntity(
      bikeId: 'b1',
      templateId: 'bajaj_pulsar_150',
      ridingProfile: RidingProfile.severe,
      onboardedAt: now,
    ));

    final router = GoRouter(routes: [
      GoRoute(
          path: '/',
          builder: (_, __) =>
              AddMaintenanceLogScreen(bikeId: 'b1', visitId: visitId)),
    ]);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        garageProvider.overrideWith(() => _Garage([bike])),
        currencyProvider.overrideWith((ref) => CurrencyNotifier(currency)),
        maintenanceProvider.overrideWith(() => logsNotifier),
        maintenanceConfigProvider.overrideWith(() => _Configs(configs)),
        maintenanceProfileProvider.overrideWith(() => profileNotifier),
        allBikesProvider.overrideWith((ref) async => [bike]),
        isMaintenanceCustomizedProvider.overrideWith((ref, id) async => true),
        bikeUsageProvider.overrideWith((ref, id) async => const BikeUsage(
            UsageStats(
              avgDailyKm: 30,
              rideDistanceKm: 900,
              movingSeconds: 60000,
              durationSeconds: 100000,
            ),
            0)),
        maintenanceMoneyProvider.overrideWith((ref, id) async =>
            computeMoney(logs: const [], now: now, distanceKm12m: 3000)),
        canOrderPartsProvider.overrideWithValue(false),
        if (imperial)
          maintenanceImperialProvider.overrideWith((ref) => _Imperial()),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en')],
      ),
    ));
    await tester.pumpAndSettle();
  }

  Future<void> tapSave(WidgetTester tester) async {
    final save = find.byKey(const Key('visitSave'));
    await tester.ensureVisible(save);
    await tester.tap(save);
    await tester.pumpAndSettle();
  }

  testWidgets('odometer rejects negative, NaN and Infinity; nothing saved',
      (tester) async {
    await pump(tester);
    // Make sure at least one job is ticked.
    await tester.tap(find.text('Oil change').first);
    await tester.pumpAndSettle();
    for (final bad in ['-5', 'NaN', 'Infinity']) {
      await tester.enterText(find.byKey(const Key('visitOdometer')), bad);
      await tapSave(tester);
      expect(find.text('Invalid number'), findsWidgets, reason: bad);
    }
    expect(logsNotifier.saveCalls, 0);
  });

  testWidgets('Save from the top checks and reveals an off-screen field',
      (tester) async {
    await pump(tester);
    tester.view.physicalSize = const Size(400, 500);
    await tester.pumpAndSettle();
    final field = find.byKey(const Key('visitOdometer'));
    await tester.enterText(field, '-5');
    FocusManager.instance.primaryFocus?.unfocus();
    tester
        .state<ScrollableState>(find.byType(Scrollable).first)
        .position
        .jumpTo(0);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('visitSave')));
    await tester.pumpAndSettle();
    expect(logsNotifier.saveCalls, 0);
    expect(tester.getRect(field).bottom, lessThanOrEqualTo(500));
  });

  testWidgets('a negative cost is rejected', (tester) async {
    await pump(tester);
    await tester.tap(find.text('Oil change').first);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('visitOdometer')), '12500');
    await tester.enterText(find.byKey(const Key('visitCost')), '-100');
    await tapSave(tester);
    expect(find.text('Invalid number'), findsWidgets);
    expect(logsNotifier.saveCalls, 0);
  });

  testWidgets('a throwing save re-enables the button and tells the rider',
      (tester) async {
    await pump(tester, throwOnSave: true);
    await tester.tap(find.text('Oil change').first);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('visitOdometer')), '12500');
    await tapSave(tester);

    expect(logsNotifier.saveCalls, 1);
    expect(find.text("Couldn't save the visit. Please try again."),
        findsOneWidget);
    final button =
        tester.widget<TextButton>(find.byKey(const Key('visitSave')));
    expect(button.onPressed, isNotNull);
  });

  // Ported from the deleted QuickServiceSheet test: odometer and cost chips.
  testWidgets('odometer and cost chips fill the fields; save keeps them',
      (tester) async {
    await pump(tester);
    String text(String key) =>
        tester.widget<TextFormField>(find.byKey(Key(key))).controller!.text;
    expect(text('visitOdometer'), '13500');

    await tester.ensureVisible(find.text('+50'));
    await tester.tap(find.text('+50'));
    await tester.pump();
    expect(text('visitOdometer'), '13550');
    await tester.ensureVisible(find.text('-100'));
    await tester.tap(find.text('-100'));
    await tester.pump();
    expect(text('visitOdometer'), '13450');
    await tester.ensureVisible(find.text('Current (13500)'));
    await tester.tap(find.text('Current (13500)'));
    await tester.pump();
    expect(text('visitOdometer'), '13500');

    await tester.ensureVisible(find.text('৳1,200'));
    await tester.tap(find.text('৳1,200'));
    await tester.pump();
    expect(text('visitCost'), '1200');
    await tester.ensureVisible(find.text('৳0 (Free)'));
    await tester.tap(find.text('৳0 (Free)'));
    await tester.pump();
    expect(text('visitCost'), '0');
    await tester.ensureVisible(find.text('৳650'));
    await tester.tap(find.text('৳650'));
    await tester.pump();

    await tester.tap(find.text('Oil change').first);
    await tester.pumpAndSettle();
    await tapSave(tester);
    expect(logsNotifier.saveCalls, 1);
    expect(logsNotifier.lastDraft!.totalCost, 650);
    expect(logsNotifier.lastDraft!.odometerKm, 13500);
  });

  testWidgets('quick amounts are for taka only; free is for everyone',
      (tester) async {
    await pump(tester, currency: 'EUR');
    expect(find.text('€0 (Free)'), findsOneWidget);
    expect(find.text('€250'), findsNothing);
    expect(find.textContaining('৳'), findsNothing);
  });

  testWidgets('clearing the cost of a one-item visit clears its price',
      (tester) async {
    await pump(tester,
        visitId: 'old',
        logs: [_oil('old', DateTime(2026, 1, 1), 12500, cost: 500)]);
    await tester.enterText(find.byKey(const Key('visitCost')), '');
    await tapSave(tester);
    expect(logsNotifier.lastDraft!.items.single.cost, isNull);
  });

  testWidgets('only the latest oil change sets the bike oil grade',
      (tester) async {
    final logs = [
      _oil('old', DateTime(2025, 6, 1), 12000),
      _oil('new', DateTime(2026, 6, 1), 13000),
    ];
    await pump(tester, visitId: 'old', logs: logs);
    await tapSave(tester);
    expect(logsNotifier.saveCalls, 1);
    expect(profileNotifier.applied, isNull);

    await tester.pumpWidget(const SizedBox());
    await pump(tester, visitId: 'new', logs: logs);
    await tapSave(tester);
    expect(profileNotifier.applied, OilGrade.mineral);
  });

  testWidgets('imperial: shows miles, saves km', (tester) async {
    await pump(tester, imperial: true);
    expect(find.text('mi'), findsOneWidget);
    final field = find.byKey(const Key('visitOdometer'));
    expect(tester.widget<TextFormField>(field).controller!.text,
        '8389'); // 13500 km
    await tester.enterText(field, '1000');
    await tester.tap(find.text('Oil change').first);
    await tester.pumpAndSettle();
    await tapSave(tester);
    expect(logsNotifier.lastDraft!.odometerKm, closeTo(1609.3, 0.5));
  });
}

MaintenanceEntity _oil(String visit, DateTime date, double km,
        {double? cost}) =>
    MaintenanceEntity(
      id: visit,
      visitId: visit,
      bikeId: 'b1',
      serviceType: ServiceType.oilChange,
      date: date,
      odometerKm: km,
      cost: cost,
      partGrade: OilGrade.mineral.name,
      createdAt: date,
    );

class _Imperial extends MaintenanceImperialNotifier {
  _Imperial() {
    state = true;
  }
}

class _Garage extends GarageNotifier {
  _Garage(this._bikes);
  final List<BikeEntity> _bikes;
  @override
  Future<List<BikeEntity>> build() async => _bikes;
}

class _Logs extends MaintenanceNotifier {
  _Logs({this.throwOnSave = false, this.logs = const []});
  final bool throwOnSave;
  final List<MaintenanceEntity> logs;
  int saveCalls = 0;
  VisitDraft? lastDraft;
  @override
  Future<List<MaintenanceEntity>> build(String bikeId) async => logs;
  @override
  Future<void> updateVisit(String visitKey, VisitDraft draft) async {
    saveCalls++;
    lastDraft = draft;
  }

  @override
  Future<String> saveVisit(VisitDraft draft) async {
    saveCalls++;
    lastDraft = draft;
    if (throwOnSave) throw StateError('disk full');
    return 'v';
  }
}

class _Configs extends MaintenanceConfigNotifier {
  _Configs(this._configs);
  final List<MaintenanceConfigEntity> _configs;
  @override
  Future<List<MaintenanceConfigEntity>> build(String bikeId) async => _configs;
}

class _Profile extends MaintenanceProfileNotifier {
  _Profile(this._p);
  final MaintenanceProfileEntity? _p;
  @override
  Future<MaintenanceProfileEntity?> build(String bikeId) async => _p;
  OilGrade? applied;
  @override
  Future<void> applyOilGrade(OilGrade grade) async => applied = grade;
}
