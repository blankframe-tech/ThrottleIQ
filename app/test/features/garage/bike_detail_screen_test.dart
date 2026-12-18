import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/garage/domain/entities/bike_entity.dart';
import 'package:throttleiq/features/garage/presentation/providers/garage_provider.dart';
import 'package:throttleiq/features/garage/presentation/screens/bike_detail_screen.dart';
import 'package:throttleiq/features/garage/presentation/screens/bike_rides_screen.dart';
import 'package:throttleiq/features/ride/presentation/providers/ride_recording_provider.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

/// #313: a live bike opens its Maintenance page; bike detail is now only the
/// archived view. The rides list and GPX import moved to [BikeRidesScreen].
void main() {
  final archived = BikeEntity(
    id: 'b1',
    userId: 'u1',
    brand: 'Bajaj',
    model: 'Pulsar 150',
    createdAt: DateTime(2025, 1, 1),
    isArchived: true,
    archivedAt: DateTime(2026, 1, 1),
  );

  Future<void> pump(WidgetTester tester, Widget screen,
      {List<BikeEntity> bikes = const []}) async {
    await tester.pumpWidget(ProviderScope(
      overrides: [
        allBikesProvider.overrideWith((ref) async => bikes),
        rideHistoryProvider.overrideWith((ref, id) async => []),
      ],
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en')],
        home: screen,
      ),
    ));
    await tester.pumpAndSettle();
  }

  testWidgets('an archived bike keeps the unarchive / delete-now view',
      (tester) async {
    await pump(tester, const BikeDetailScreen(bikeId: 'b1'), bikes: [archived]);
    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('bike-delete-now')), findsOneWidget);
    expect(find.byIcon(Icons.unarchive_outlined), findsOneWidget);
    // The old live-bike chrome is gone.
    expect(find.byKey(const Key('bike-hibernate')), findsNothing);
    expect(find.byKey(const Key('bikeFuelCard')), findsNothing);
  });

  testWidgets('an unknown bike says so', (tester) async {
    await pump(tester, const BikeDetailScreen(bikeId: 'nope'));
    expect(find.text('Bike not found'), findsOneWidget);
  });

  testWidgets('rides screen: empty state and GPX import for a live bike',
      (tester) async {
    final live = BikeEntity(
        id: 'b1',
        userId: 'u1',
        brand: 'Bajaj',
        model: 'Pulsar 150',
        createdAt: DateTime(2025, 1, 1));
    await pump(tester, const BikeRidesScreen(bikeId: 'b1'), bikes: [live]);
    expect(find.byKey(const Key('bike_import_gpx')), findsOneWidget);
    expect(find.text('No rides yet for this bike'), findsOneWidget);
  });

  testWidgets('rides screen: no GPX import for an archived bike',
      (tester) async {
    await pump(tester, const BikeRidesScreen(bikeId: 'b1'), bikes: [archived]);
    expect(find.byKey(const Key('bike_import_gpx')), findsNothing);
  });
}
