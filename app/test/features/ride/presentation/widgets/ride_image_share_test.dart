import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/core/utils/geo_math.dart';
import 'package:throttleiq/features/ride/domain/entities/ride_entity.dart';
import 'package:throttleiq/features/ride/presentation/widgets/ride_image_share.dart';
import 'package:throttleiq/features/social/domain/utilities/privacy_zone_salt.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  // About 11 km due north with a kink, one point every ~55 m.
  final raw = [
    for (var i = 0; i <= 200; i++)
      LatLng(23.80 + i * 0.0005, 90.40 + (i > 100 ? 0.01 : 0)),
  ];
  final ride = RideEntity(
    id: 'r1',
    userId: 'u1',
    bikeId: 'b1',
    startTime: DateTime(2026, 12, 23, 8),
    distanceM: 12480,
    durationSeconds: 1800,
    movingSeconds: 1500,
  );

  Future<void> pump(WidgetTester tester, List<LatLng> route) async {
    await tester.pumpWidget(ProviderScope(
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body:
              RideImageSheet(ride: ride, route: Future.value(route), score: 90),
        ),
      ),
    ));
    await tester.pumpAndSettle();
  }

  final routePaint = find.byWidgetPredicate(
      (w) => w is CustomPaint && w.painter is RideRoutePainter);

  testWidgets('draws the trimmed route; the ends never appear', (tester) async {
    final route = await trimmedRouteForImage('u1', raw,
        salt: PrivacyZoneSalt(firestore: FakeFirebaseFirestore()));
    await pump(tester, route);

    final drawn =
        (tester.widget<CustomPaint>(routePaint).painter! as RideRoutePainter)
            .points;
    expect(drawn.length, greaterThan(1));
    for (final p in drawn) {
      expect(haversineMetersLatLng(p, raw.first), greaterThan(200));
      expect(haversineMetersLatLng(p, raw.last), greaterThan(200));
    }
    expect(find.byType(QrImageView), findsOneWidget);
    expect(find.textContaining('23.8'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a ride with no route left still makes a card', (tester) async {
    await pump(tester, const []);
    expect(routePaint, findsNothing);
    expect(find.text('ThrottleIQ'), findsOneWidget);
    expect(find.text('12.5 km'), findsOneWidget);
    expect(find.text('25:00'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
