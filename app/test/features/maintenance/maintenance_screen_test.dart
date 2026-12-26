import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/services/phone_country.dart';
import 'package:throttleiq/features/maintenance/presentation/maintenance_l10n.dart';
import 'package:throttleiq/l10n/app_localizations_en.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/features/garage/domain/entities/bike_entity.dart';
import 'package:throttleiq/features/garage/presentation/providers/garage_provider.dart';
import 'package:throttleiq/features/maintenance/domain/calculators/maintenance_money.dart';
import 'package:throttleiq/features/maintenance/domain/calculators/riding_conditions.dart';
import 'package:throttleiq/features/maintenance/domain/catalog/schedule_templates.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_entity.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_profile.dart';
import 'package:throttleiq/features/maintenance/presentation/providers/maintenance_provider.dart';
import 'package:throttleiq/features/maintenance/presentation/screens/add_maintenance_log_screen.dart';
import 'package:throttleiq/features/maintenance/presentation/screens/check_detail_screen.dart';
import 'package:throttleiq/features/maintenance/presentation/screens/maintenance_screen.dart';
import 'package:throttleiq/features/maintenance/presentation/screens/maintenance_records_screen.dart';
import 'package:throttleiq/features/maintenance/presentation/screens/maintenance_setup_screen.dart';
import 'package:throttleiq/features/maintenance/presentation/widgets/maintenance_check_row.dart';
import 'package:throttleiq/features/maintenance/presentation/widgets/up_next_card.dart'
    show heroSnoozeProvider;
import 'package:throttleiq/l10n/app_localizations.dart';

/// Renders the redesigned page end to end from fixed data: hero, strip,
/// urgency groups, quick check, visit history, money and papers — catching
/// layout overflows and wiring mistakes no unit test sees.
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
    // Just confirmed, so the weekly odometer check (#310) stays closed.
    odometerConfirmedAt: now,
  );

  MaintenanceEntity log(String id, ServiceType t, double km, int daysAgo,
          {String? visit, double? total, String? shop}) =>
      MaintenanceEntity(
        id: id,
        bikeId: 'b1',
        serviceType: t,
        date: now.subtract(Duration(days: daysAgo)),
        odometerKm: km,
        createdAt: now,
        visitId: visit,
        visitTotal: total,
        shopName: shop,
      );

  final logs = [
    log('1', ServiceType.oilChange, 12100, 40,
        visit: 'v1', total: 1400, shop: 'Rahim Motors'),
    log('2', ServiceType.chain, 12100, 40, visit: 'v1', total: 1400),
    log('3', ServiceType.airFilter, 12100, 40, visit: 'v1', total: 1400),
    log('4', ServiceType.tire, 9000, 200),
  ];
  final configs = configsFromTemplate(
      bikeId: 'b1', template: templateById('generic_commuter'));

  Future<void> pump(WidgetTester tester,
      {required bool onboarded,
      Widget? screen,
      List<BikeEntity> garage = const [],
      List<BikeEntity> allBikes = const []}) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(400, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final router = GoRouter(routes: [
      GoRoute(
          path: '/',
          builder: (_, __) => screen ?? const MaintenanceScreen(bikeId: 'b1')),
    ]);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        phoneCountryProvider.overrideWith((ref) async => 'BD'),
        garageProvider
            .overrideWith(() => _Garage(garage.isEmpty ? [bike] : garage)),
        allBikesProvider.overrideWith((ref) async => allBikes),
        maintenanceProvider.overrideWith(() => _Logs(logs)),
        maintenanceConfigProvider.overrideWith(() => _Configs(configs)),
        maintenanceProfileProvider.overrideWith(() => _Profile(onboarded
            ? MaintenanceProfileEntity(
                bikeId: 'b1',
                templateId: 'generic_commuter',
                ridingProfile: RidingProfile.severe,
                adaptIntervals: true,
                onboardedAt: now,
              )
            : null)),
        isMaintenanceCustomizedProvider
            .overrideWith((ref, id) async => onboarded),
        bikeUsageProvider.overrideWith((ref, id) async => const BikeUsage(
            UsageStats(
              avgDailyKm: 30,
              rideDistanceKm: 900,
              movingSeconds: 60000,
              durationSeconds: 100000,
            ),
            0)),
        paperworkProvider.overrideWith(() => _Papers([
              PaperworkEntity(
                bikeId: 'b1',
                kind: PaperworkKind.taxToken,
                expiresOn: now.add(const Duration(days: 12)),
              ),
            ])),
        precheckIssuesProvider.overrideWith(() => _Issues([
              PrecheckIssue(
                id: 'p1',
                bikeId: 'b1',
                item: PrecheckItem.chain,
                createdAt: now,
              ),
            ])),
        maintenanceMoneyProvider.overrideWith((ref, id) async =>
            computeMoney(logs: logs, now: now, distanceKm12m: 3000)),
        canOrderPartsProvider.overrideWithValue(false),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        theme: ThemeData(splashFactory: InkRipple.splashFactory),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en'), Locale('bn')],
      ),
    ));
    await tester.pumpAndSettle();
  }

  testWidgets('shows the forecast page for a set-up bike', (tester) async {
    await pump(tester, onboarded: true);
    expect(tester.takeException(), isNull);

    expect(find.text('UP NEXT'), findsOneWidget);
    expect(find.byKey(const Key('heroDoneIt')), findsOneWidget);
    expect(find.textContaining('NEEDS ATTENTION'),
        findsOneWidget); // labels are upper-cased
    expect(find.text('Chain'), findsWidgets); // quick-check issue row
    expect(find.byKey(const Key('logVisitFab')), findsOneWidget);
    expect(find.byKey(const Key('maintenanceSetupCard')), findsNothing);
    // Severe roads shortened the air filter, and the row says so.
    expect(find.textContaining('Dusty or wet roads'), findsWidgets);

    expect(find.byKey(const Key('maintenanceRecordsLink')), findsOneWidget);

    // Bike page pieces (#313): header, fuel row, rides link, bike menu.
    expect(find.byKey(const Key('maintenanceBikeHeader')), findsOneWidget);
    expect(find.text('Bajaj Pulsar 150'), findsWidgets);
    expect(find.byKey(const Key('bikeFuelCard')), findsOneWidget);
    expect(find.byKey(const Key('maintenanceRidesLink')), findsOneWidget);
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    expect(find.text('Edit Bike'), findsOneWidget);
    expect(find.text('Hibernate'), findsOneWidget);
    expect(find.text('Archive or delete bike'), findsOneWidget);
    await tester.tapAt(const Offset(5, 5)); // close the menu
    await tester.pumpAndSettle();

    // History, costs and paperwork moved to the records screen.
    await pump(tester,
        onboarded: true, screen: const MaintenanceRecordsScreen(bikeId: 'b1'));
    expect(find.text('Service visit'), findsOneWidget); // 3-item visit
    expect(find.byKey(const Key('maintenanceFuelLink')), findsOneWidget);
    expect(find.textContaining('Tax token'), findsOneWidget);
  });

  for (final onboarded in [true, false]) {
    testWidgets('the back arrow has a spoken name (set up: $onboarded)',
        (tester) async {
      await pump(tester,
          onboarded: onboarded,
          screen: Builder(
              builder: (context) => TextButton(
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => const MaintenanceScreen(bikeId: 'b1'))),
                  child: const Text('open'))));
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Back'), findsOneWidget);
    });
  }

  testWidgets('remind me later offers 3 days, 1 week or 500 km; km is stored',
      (tester) async {
    await pump(tester, onboarded: true);
    await tester.tap(find.text('Remind me later'));
    await tester.pumpAndSettle();
    expect(find.text('3 days'), findsOneWidget);
    expect(find.text('1 week'), findsOneWidget);
    expect(find.text('After 500 km'), findsOneWidget);
    await tester.tap(find.byKey(const Key('snoozeKm')));
    await tester.pumpAndSettle();
    final container = ProviderScope.containerOf(
        tester.element(find.byType(MaintenanceScreen)));
    final snoozes = container.read(heroSnoozeProvider).values.single;
    // 12,000 km + 1,500 km of rides + 500.
    expect(snoozes.untilKm, 14000);
    expect(snoozes.until, isNull);
  });

  testWidgets('a hibernated bike shows the paused banner and a Wake action',
      (tester) async {
    final napping = BikeEntity(
      id: 'b1',
      userId: 'u1',
      brand: 'Bajaj',
      model: 'Pulsar 150',
      createdAt: DateTime(2025, 1, 1),
      hibernatedAt: now,
    );
    await pump(tester, onboarded: true, garage: [
      BikeEntity(
          id: 'other',
          userId: 'u1',
          brand: 'Honda',
          model: 'CB',
          createdAt: DateTime(2025, 1, 1))
    ], allBikes: [
      napping
    ]);
    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('maintenancePausedBanner')), findsOneWidget);
    expect(find.text('UP NEXT'), findsNothing);
    expect(find.byKey(const Key('logVisitFab')), findsNothing);
    expect(find.byKey(const Key('maintenanceBikeHeader')), findsOneWidget);
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    expect(find.text('Wake up'), findsOneWidget);
    expect(find.text('Hibernate'), findsNothing);
  });

  testWidgets('log a visit: due items pre-ticked, bundles, oil details',
      (tester) async {
    await pump(tester,
        onboarded: true, screen: const AddMaintenanceLogScreen(bikeId: 'b1'));
    expect(tester.takeException(), isNull);
    expect(find.text('Log a visit'), findsOneWidget);
    expect(find.text('General servicing'), findsOneWidget);
    expect(find.byKey(const Key('visitSave')), findsOneWidget);
    // Tick oil via its bundle: the oil details appear.
    await tester.tap(find.text('Oil change').first);
    await tester.pumpAndSettle();
    expect(find.text('ENGINE OIL'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('log a visit warns, without blocking, on a low odometer (#40)',
      (tester) async {
    await pump(tester,
        onboarded: true, screen: const AddMaintenanceLogScreen(bikeId: 'b1'));
    const warning = "Lower than an earlier visit's reading. "
        'If the odometer was replaced, you can still save.';
    await tester.enterText(find.byKey(const Key('visitOdometer')), '20000');
    await tester.pump();
    expect(find.text(warning), findsNothing);

    await tester.enterText(find.byKey(const Key('visitOdometer')), '5000');
    await tester.pump();
    expect(find.text(warning), findsOneWidget);
    // A warning, not a validation error: the form still validates.
    final form = tester.state<FormState>(find.byType(Form));
    expect(form.validate(), isTrue);
  });

  testWidgets('setup screen renders the suggested schedule', (tester) async {
    await pump(tester,
        onboarded: false, screen: const MaintenanceSetupScreen(bikeId: 'b1'));
    expect(tester.takeException(), isNull);
    expect(find.text('Bajaj Pulsar 150'), findsWidgets); // bike + schedule
    final pill = scheduleSourceLabel(AppLocalizationsEn(),
        suggestTemplate(brand: 'Bajaj', model: 'Pulsar 150', cc: 150));
    expect(
        find.text(pill.toUpperCase()), findsOneWidget); // pills are upper-cased
    expect(find.byKey(const Key('setupSave')), findsOneWidget);
  });

  testWidgets('setup asks a used bike about wear items it has no log for',
      (tester) async {
    await pump(tester,
        onboarded: false, screen: const MaintenanceSetupScreen(bikeId: 'b1'));
    final pads = find.byKey(const Key('history-rearDrumPads'));
    expect(pads, findsOneWidget);
    expect(find.byKey(const Key('history-chain')), findsNothing); // logged
    await tester
        .tap(find.descendant(of: pads, matching: find.text('Done before')));
    await tester.pumpAndSettle();
    expect(find.descendant(of: pads, matching: find.byType(TextField)),
        findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('part detail renders history and interval source',
      (tester) async {
    await pump(tester,
        onboarded: true,
        screen: const CheckDetailScreen(bikeId: 'b1', checkKey: 'oilChange'));
    expect(tester.takeException(), isNull);
    expect(find.text('From your bike\'s schedule'), findsOneWidget);
    expect(find.text('HISTORY'), findsOneWidget);
  });

  testWidgets('day moves on at midnight and on resume (#59)', (tester) async {
    var clock = DateTime(2026, 3, 9, 23, 59, 30);
    await pump(tester,
        onboarded: true,
        screen: MaintenanceScreen(bikeId: 'b1', clock: () => clock));
    final container = ProviderScope.containerOf(
        tester.element(find.byType(MaintenanceScreen)));
    expect(container.read(maintenanceTodayProvider), DateTime(2026, 3, 9));

    clock = DateTime(2026, 3, 10, 0, 0, 1);
    await tester.pump(const Duration(seconds: 31));
    expect(container.read(maintenanceTodayProvider), DateTime(2026, 3, 10));

    clock = DateTime(2026, 3, 12, 8);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(container.read(maintenanceTodayProvider), DateTime(2026, 3, 12));
  });

  testWidgets('a bike that was never set up gets the setup card',
      (tester) async {
    await pump(tester, onboarded: false);
    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('maintenanceSetupCard')), findsOneWidget);
  });
}

class _Garage extends GarageNotifier {
  _Garage(this._bikes);
  final List<BikeEntity> _bikes;
  @override
  Future<List<BikeEntity>> build() async => _bikes;
}

class _Logs extends MaintenanceNotifier {
  _Logs(this._logs);
  final List<MaintenanceEntity> _logs;
  @override
  Future<List<MaintenanceEntity>> build(String bikeId) async => _logs;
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
}

class _Papers extends PaperworkNotifier {
  _Papers(this._p);
  final List<PaperworkEntity> _p;
  @override
  Future<List<PaperworkEntity>> build(String bikeId) async => _p;
}

class _Issues extends PrecheckIssuesNotifier {
  _Issues(this._i);
  final List<PrecheckIssue> _i;
  @override
  Future<List<PrecheckIssue>> build(String bikeId) async => _i;
}
