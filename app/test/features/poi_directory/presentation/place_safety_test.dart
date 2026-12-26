import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/core/services/last_known_position.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/poi_directory/data/ride_places_cache.dart';
import 'package:throttleiq/features/poi_directory/domain/entities/place_entity.dart';
import 'package:throttleiq/features/poi_directory/domain/entities/review_entity.dart';
import 'package:throttleiq/features/poi_directory/presentation/providers/places_provider.dart';
import 'package:throttleiq/features/poi_directory/presentation/screens/add_place_screen.dart';
import 'package:throttleiq/features/poi_directory/presentation/screens/place_detail_screen.dart';
import 'package:throttleiq/features/poi_directory/presentation/widgets/place_launch_actions.dart';
import 'package:throttleiq/features/profile/presentation/providers/profile_providers.dart';
import 'package:throttleiq/features/ride/domain/entities/ride_entity.dart';
import 'package:throttleiq/features/ride/presentation/providers/ride_recording_provider.dart';
import 'package:throttleiq/l10n/app_localizations.dart';
import 'package:throttleiq/shared/widgets/map_location_picker.dart';

import '../../../fake_last_known.dart';

class _User extends Mock implements User {
  @override
  String get uid => 'me';
}

final _place = PlaceEntity(
  id: 'p1',
  name: 'Pump',
  category: PlaceCategory.fuel,
  latitude: 23.8,
  longitude: 90.4,
  geohash: 'wh0r',
  address: '',
  hours: 'Sat-Thu 9am-10pm, Friday after Jumma prayer from 3pm until 10pm',
  createdBy: 'u1',
  createdAt: DateTime(2026),
);

ReviewEntity _review(String uid) => ReviewEntity(
      id: '${uid}_p1',
      placeId: 'p1',
      userId: uid,
      stars: 4,
      text: 'By $uid',
      createdAt: DateTime(2026),
    );

Position _fix(double lat) => Position(
      latitude: lat,
      longitude: 90.4,
      timestamp: DateTime.now(),
      accuracy: 5,
      altitude: 0,
      altitudeAccuracy: 0,
      heading: 0,
      headingAccuracy: 0,
      speed: 0,
      speedAccuracy: 0,
    );

Widget _app(Widget home) => MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: home,
    );

/// A recorder that refuses to start: no bike.
class _Blocked extends StateNotifier<RideRecordingState>
    implements RideRecordingNotifier {
  _Blocked() : super(const RideRecordingState());

  @override
  Future<void> startRide({
    bool userInitiated = true,
    String? bikeId,
    BikeAttributionConfidence bikeConfidence = BikeAttributionConfidence.high,
    String? routeId,
    String? routeName,
  }) async =>
      state = state.copyWith(error: kNoBikeRecordingError);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Cached places, and a server that never answers.
class _HungCache extends RidePlacesCache {
  _HungCache()
      : super(
            fetchCell: (_) async => [],
            fetchSince: (_) async => (<PlaceEntity>[], null));

  @override
  Future<List<PlaceEntity>> nearby(
          double lat, double lng, double radiusKm) async =>
      [_place];

  @override
  Future<void> refresh(double lat, double lng, double radiusKm) =>
      Completer<void>().future;
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> pumpDetail(WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        currentUserProvider.overrideWithValue(_User()),
        blockedUsersProvider.overrideWith((ref) async => {'harasser'}),
        placeDetailProvider('p1').overrideWith((ref) => Stream.value(_place)),
        reviewsForPlaceProvider('p1').overrideWith((ref) => Stream.value(
            [_review('me'), _review('other'), _review('harasser')])),
      ],
      child: _app(const PlaceDetailScreen(placeId: 'p1')),
    ));
    await tester.pumpAndSettle();
  }

  testWidgets(
      "reviews: report another rider's, not your own; blocked riders hidden",
      (tester) async {
    await pumpDetail(tester);
    expect(find.text('By harasser'), findsNothing);
    expect(
        find.descendant(
            of: find.byKey(const Key('review_actions_me_p1')),
            matching: find.byIcon(Icons.more_vert)),
        findsNothing);
    await tester.tap(find.byKey(const Key('review_actions_other_p1')));
    await tester.pumpAndSettle();
    expect(find.text('Report'), findsOneWidget);
    expect(find.text('Block User'), findsOneWidget);
    // Long hours text wraps instead of overflowing.
    expect(tester.takeException(), isNull);
  });

  testWidgets('a review cannot be sent before a star is picked',
      (tester) async {
    await pumpDetail(tester);
    await tester.enterText(find.byType(TextField), 'Bad fuel');
    await tester.pumpAndSettle();
    ElevatedButton submit() =>
        tester.widget(find.widgetWithText(ElevatedButton, 'Submit review'));
    expect(submit().onPressed, isNull);
    await tester.tap(find.byIcon(Icons.star_border).first);
    await tester.pumpAndSettle();
    expect(submit().onPressed, isNotNull);
  });

  testWidgets('Add place takes a new fix and offers no camera or police',
      (tester) async {
    var reads = 0;
    final container = ProviderContainer(overrides: [
      currentUserProvider.overrideWithValue(_User()),
      currentPositionProvider
          .overrideWith((ref) async => _fix(++reads == 1 ? 23.7 : 23.9)),
    ]);
    addTearDown(container.dispose);
    // The fix from when Places was first opened, 20 km ago.
    await container.read(currentPositionProvider.future);

    await tester.pumpWidget(UncontrolledProviderScope(
        container: container, child: _app(const AddPlaceScreen())));
    await tester.pumpAndSettle();

    final map =
        tester.widget<MapLocationPicker>(find.byType(MapLocationPicker));
    expect(map.initialCenter.latitude, 23.9);
    expect(find.text(PlaceCategory.police.icon), findsNothing);
    // Cameras are added here; only checkposts come from the ride menu.
    expect(find.text(PlaceCategory.aiCamera.icon), findsOneWidget);
  });

  group('Add place without a fix', () {
    const hint = 'Pick the location on the map first.';

    Future<void> pumpAddPlace(WidgetTester tester) async {
      await tester.pumpWidget(ProviderScope(
        overrides: [
          currentUserProvider.overrideWithValue(_User()),
          currentPositionProvider.overrideWith((ref) async =>
              throw const PlaceLocationException(
                  PlaceLocationProblem.serviceDisabled)),
        ],
        child: _app(const AddPlaceScreen()),
      ));
      await tester.pumpAndSettle();
    }

    // Asks for the pin's address, which needs a pick just as saving does.
    Future<void> usePin(WidgetTester tester) async {
      final button = find.text("Use the pin's area");
      await tester.ensureVisible(button);
      await tester.tap(button);
      await tester.pump();
    }

    MapLocationPicker picker(WidgetTester tester) =>
        tester.widget(find.byType(MapLocationPicker));

    testWidgets('opens where the phone last was, but that is no pick',
        (tester) async {
      FakeLastKnown.install(14.6, 121);
      await pumpAddPlace(tester);
      expect(picker(tester).initialCenter, const LatLng(14.6, 121));
      expect(picker(tester).initialZoom, 15);
      await usePin(tester);
      expect(find.text(hint), findsOneWidget);
    });

    testWidgets('the world view is no pick, nor is a pan across it',
        (tester) async {
      FakeLastKnown.install(null, null);
      await pumpAddPlace(tester);
      expect(picker(tester).initialCenter, worldViewCenter);
      expect(picker(tester).initialZoom, worldViewZoom);
      await tester.drag(find.byType(MapLocationPicker), const Offset(-60, 0));
      await tester.pumpAndSettle();
      await usePin(tester);
      expect(find.text(hint), findsOneWidget);
    });

    testWidgets('zoomed in on a street from the world view, it is a pick',
        (tester) async {
      FakeLastKnown.install(null, null);
      await pumpAddPlace(tester);
      picker(tester).onLocationChanged(const LatLng(14.6, 121), 15);
      await usePin(tester);
      expect(find.text(hint), findsNothing);
      await tester.pumpAndSettle();
    });
  });

  testWidgets('a hung server does not hold back the cached places',
      (tester) async {
    final container = ProviderContainer(overrides: [
      currentPositionProvider.overrideWith((ref) async => _fix(23.8)),
      placesCacheProvider.overrideWithValue(_HungCache()),
    ]);
    addTearDown(container.dispose);
    List<PlaceEntity>? got;
    unawaited(
        container.read(nearbyPlacesProvider(10).future).then((v) => got = v));
    await tester.pump(placesRefreshTimeout + const Duration(seconds: 1));
    expect(got, hasLength(1));
  });

  testWidgets('a blocked recording says so, and is asked again next time',
      (tester) async {
    SharedPreferences.setMockInitialValues(
        {PlaceLaunchActions.directionsChoiceKey: 'record'});
    await tester.pumpWidget(ProviderScope(
      overrides: [
        rideRecordingProvider.overrideWith((ref) => _Blocked()),
      ],
      child: _app(Scaffold(
        body: Consumer(
          builder: (context, ref, _) => TextButton(
            onPressed: () =>
                PlaceLaunchActions.openDirections(context, ref, _place),
            child: const Text('go'),
          ),
        ),
      )),
    ));
    await tester.tap(find.text('go'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Please add a bike before recording a ride.'),
        findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(PlaceLaunchActions.directionsChoiceKey), isNull);
  });
}
