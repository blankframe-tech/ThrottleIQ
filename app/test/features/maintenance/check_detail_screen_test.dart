import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/features/maintenance/domain/calculators/maintenance_forecast.dart';
import 'package:throttleiq/features/maintenance/domain/calculators/riding_conditions.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_entity.dart';
import 'package:throttleiq/features/maintenance/presentation/providers/maintenance_provider.dart';
import 'package:throttleiq/features/maintenance/presentation/screens/check_detail_screen.dart';
import 'package:throttleiq/features/maintenance/presentation/widgets/maintenance_check_row.dart';
import 'package:throttleiq/features/maintenance/presentation/widgets/order_part_sheet.dart';
import 'package:throttleiq/l10n/app_localizations.dart';
import 'package:throttleiq/l10n/app_localizations_en.dart';

/// The single part-detail view (CheckDetailsSheet was folded into it):
/// wear countdown, interval source, adaptation breakdown, log and order
/// actions.
void main() {
  final en = AppLocalizationsEn();
  const config = MaintenanceConfigEntity(
    bikeId: 'b1',
    serviceType: ServiceType.oilChange,
    intervalKm: 3000,
    intervalDays: 120,
    source: IntervalSource.template,
    isEnabled: true,
  );
  CheckForecast forecast({bool adapted = false}) => CheckForecast(
        key: 'oilChange',
        serviceType: ServiceType.oilChange,
        kmLimit: adapted ? 2400 : 3000,
        baseKmLimit: 3000,
        kmSince: 2720,
        kmLeft: 280,
        daysLimit: 120,
        daysLeft: 12,
        lastServiceKm: 14000,
        lastServiceDate: DateTime.now().subtract(const Duration(days: 30)),
        status: ReminderStatus.dueSoon,
        reasons: adapted
            ? const [AdaptReason(AdaptReasonKind.severeRoads, 0.8)]
            : const [],
      );

  Future<void> pump(WidgetTester tester,
      {bool adapted = false, bool canOrder = false}) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(430, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final router = GoRouter(routes: [
      GoRoute(
          path: '/',
          builder: (_, __) =>
              const CheckDetailScreen(bikeId: 'b1', checkKey: 'oilChange')),
      GoRoute(
          path: '/home/maintenance/add',
          builder: (_, s) => Text('ADD ${s.uri.query}')),
    ]);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        maintenanceConfigProvider.overrideWith(() => _Configs([config])),
        maintenanceProvider.overrideWith(() => _Logs()),
        maintenanceForecastProvider
            .overrideWith((ref, id) => [forecast(adapted: adapted)]),
        canOrderPartsProvider.overrideWithValue(canOrder),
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

  testWidgets('shows countdown, interval and source; not adapted: no factors',
      (tester) async {
    await pump(tester);
    expect(find.textContaining('280'), findsWidgets);
    expect(find.textContaining('3,000'), findsWidgets);
    expect(find.text(en.intervalSourceTemplate), findsOneWidget);
    expect(find.textContaining('riding'), findsNothing);
    expect(find.text(en.partOrderButton), findsNothing);
  });

  testWidgets('adapted check lists why; log button opens the logger',
      (tester) async {
    await pump(tester, adapted: true);
    expect(find.textContaining('Adapted to your riding'), findsOneWidget);
    expect(find.textContaining('·'), findsWidgets);
    await tester.tap(find.text(en.logItNow));
    await tester.pumpAndSettle();
    expect(find.text('ADD bikeId=b1&serviceType=oilChange'), findsOneWidget);
  });

  testWidgets('Order part shows only when the beta gate is on, and opens',
      (tester) async {
    await pump(tester, canOrder: true);
    await tester.tap(find.text(en.partOrderButton));
    await tester.pumpAndSettle();
    expect(find.byType(OrderPartSheet), findsOneWidget);
  });
}

class _Configs extends MaintenanceConfigNotifier {
  _Configs(this._c);
  final List<MaintenanceConfigEntity> _c;
  @override
  Future<List<MaintenanceConfigEntity>> build(String bikeId) async => _c;
}

class _Logs extends MaintenanceNotifier {
  @override
  Future<List<MaintenanceEntity>> build(String bikeId) async => const [];
}
