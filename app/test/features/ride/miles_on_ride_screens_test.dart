import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/features/maintenance/presentation/providers/maintenance_provider.dart';
import 'package:throttleiq/features/profile/presentation/providers/speed_alert_provider.dart';
import 'package:throttleiq/features/profile/presentation/widgets/settings_overspeed_tile.dart';
import 'package:throttleiq/features/ride/domain/calculators/ride_analysis.dart';
import 'package:throttleiq/features/ride/domain/calculators/speed_segments.dart';
import 'package:throttleiq/features/ride/domain/entities/ride_entity.dart';
import 'package:throttleiq/features/ride/presentation/widgets/ride_analysis_section.dart';
import 'package:throttleiq/features/social/domain/entities/shared_ride_entity.dart';
import 'package:throttleiq/features/social/presentation/widgets/shared_ride_list_card.dart';
import 'package:throttleiq/l10n/app_localizations.dart';
import 'package:throttleiq/shared/widgets/full_screen_route_map_screen.dart';

/// The rider's km/mi choice on ride screens: miles show no km at all, and km
/// reads as it always did.
void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<ProviderContainer> pump(WidgetTester tester, Widget child,
      {required bool imperial}) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final container = ProviderContainer(overrides: [
      maintenanceImperialProvider
          .overrideWith((ref) => MaintenanceImperialNotifier(imperial)),
    ]);
    addTearDown(container.dispose);
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: child,
      ),
    ));
    await tester.pump(const Duration(milliseconds: 500));
    return container;
  }

  final km = find.textContaining(RegExp(r'\bkm\b'));

  final analysis = Scaffold(
    body: SingleChildScrollView(
      child: RideAnalysisSection(
        ride: RideEntity(
          id: 'r1',
          userId: 'u1',
          bikeId: '',
          startTime: DateTime(2026, 1, 1),
          distanceM: 50000,
          hardBrakeCount: 5,
        ),
        analysis: const RideAnalysis(
          readings: [],
          bandSeconds: {SpeedBand.normal: 60},
          bandMetres: {SpeedBand.normal: 600},
          corners: CornerStats(
              total: 100,
              left: 50,
              right: 50,
              longest: Duration(seconds: 5),
              leaningShare: 0.1),
          trailBrakeCount: 0,
        ),
      ),
    ),
  );

  testWidgets('ride analysis', (tester) async {
    await pump(tester, analysis, imperial: true);
    expect(km, findsNothing);
    expect(find.text('Urban (3–31)'), findsOneWidget);
    expect(find.text('Corners per mi'), findsOneWidget);
    expect(find.text('3.2'), findsOneWidget); // 100 in 31.07 mi
    expect(find.text('16.1'), findsOneWidget); // 5 in 31.07 mi, per 100
  });

  testWidgets('ride analysis in km is unchanged', (tester) async {
    await pump(tester, analysis, imperial: false);
    expect(find.text('Stopped (under 5 km/h)'), findsOneWidget);
    expect(find.text('Urban (5–50)'), findsOneWidget);
    expect(find.text('Fast (90+)'), findsOneWidget);
    expect(find.text('Corners per km'), findsOneWidget);
    expect(find.text('2.0'), findsOneWidget);
    expect(find.text('10.0'), findsOneWidget);
  });

  testWidgets('full-screen map', (tester) async {
    const map = FullScreenRouteMapScreen(
      polyline: [LatLng(51.5, -0.1), LatLng(51.6, -0.1)],
      title: 't',
      subtitle: 's',
      distanceKm: 100,
      durationSeconds: 3600,
      maxSpeedKmh: 112.654,
      avgSpeedKmh: 100,
    );
    await pump(tester, map, imperial: true);
    expect(km, findsNothing);
    expect(find.text('62.1 mi'), findsOneWidget);
    expect(find.text('70 mph'), findsOneWidget);
  });

  testWidgets('shared ride card', (tester) async {
    final card = Scaffold(
      body: SharedRideListCard(
        ride: SharedRideEntity(
          id: 'ride1',
          userId: 'user1',
          userName: 'John Doe',
          userPhotoUrl: '',
          bikeId: 'bike1',
          bikeName: 'Triumph',
          bikeType: 'Cruiser',
          rideDate: DateTime(2024, 1, 15),
          distanceKm: 50,
          durationSeconds: 3600,
          maxSpeedKmh: 100,
          polyline: const [],
          createdAt: DateTime(2024, 1, 15),
        ),
      ),
    );
    await pump(tester, card, imperial: true);
    expect(find.textContaining('31.1 mi'), findsOneWidget);
    await pump(tester, card, imperial: false);
    expect(find.textContaining('50.0 km'), findsOneWidget);
  });

  testWidgets('speed alert reads in mph but keeps the same real limit',
      (tester) async {
    const tile = Scaffold(body: SettingsOverspeedLimitTile());
    final container = await pump(tester, tile, imperial: true);
    expect(find.text('62 mph'), findsOneWidget);
    // Showing miles changes nothing: 100 km/h still.
    expect(container.read(overspeedLimitProvider), 100);

    tester.widget<Slider>(find.byType(Slider)).onChanged!(70);
    await tester.pump();
    expect(find.text('70 mph'), findsOneWidget);
    expect(container.read(overspeedLimitProvider), closeTo(112.65, 0.01));
    expect(container.read(overspeedLimitProvider.notifier).thresholdMs,
        closeTo(31.29, 0.01)); // 70 mph in m/s
  });

  testWidgets('the slider takes limits just outside its mph range',
      (tester) async {
    SharedPreferences.setMockInitialValues({'settings_overspeed_kmh': 60.0});
    await pump(tester, const Scaffold(body: SettingsOverspeedLimitTile()),
        imperial: true);
    expect(tester.takeException(), isNull);
    expect(find.text('37 mph'), findsOneWidget);
  });
}
