// Pictures for the onboarding tour (`assets/images/tour_*.jpg`): the app's
// real screens, theme and fonts over fixed demo data, 540x1098 like the tour
// frame. Not named `_test`, so the normal suite doesn't run it.
//
//   flutter test test/tour_captures.dart \
//     --dart-define=TOUR_OUT=/tmp/tour --dart-define=TOUR_TILES=/tmp/tiles
//   for f in /tmp/tour/*.png; do sips -s format jpeg -s formatOptions 85 \
//     "$f" --out "assets/images/$(basename "${f%.png}").jpg"; done
//
// TOUR_TILES (optional) holds saved OpenStreetMap tiles named `z_x_y.png` for
// the cockpit's map; missing ones are printed. Look at every picture before
// committing it, then re-check each `SlidePointer.at` in the manifest.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/cloud/firebase_providers.dart';
import 'package:throttleiq/core/database/database_helper.dart';
import 'package:throttleiq/core/services/module_offers.dart';
import 'package:throttleiq/core/theme/app_theme.dart';
import 'package:throttleiq/core/theme/theme_style_provider.dart';
import 'package:throttleiq/core/utils/rider_stats.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/forums/domain/entities/forum_entity.dart';
import 'package:throttleiq/features/forums/domain/entities/forum_post_entity.dart';
import 'package:throttleiq/features/forums/domain/forum_directory.dart';
import 'package:throttleiq/features/forums/data/repositories/forum_repository.dart';
import 'package:throttleiq/features/forums/presentation/providers/forum_providers.dart';
import 'package:throttleiq/features/garage/domain/entities/bike_entity.dart';
import 'package:throttleiq/features/garage/presentation/providers/garage_provider.dart';
import 'package:throttleiq/features/garage/presentation/screens/garage_screen.dart';
import 'package:throttleiq/features/maintenance/domain/calculators/maintenance_money.dart';
import 'package:throttleiq/features/maintenance/domain/calculators/riding_conditions.dart';
import 'package:throttleiq/features/maintenance/domain/catalog/schedule_templates.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_entity.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_profile.dart';
import 'package:throttleiq/features/maintenance/presentation/providers/fuel_provider.dart';
import 'package:throttleiq/features/maintenance/presentation/providers/maintenance_provider.dart';
import 'package:throttleiq/features/maintenance/presentation/screens/maintenance_screen.dart';
import 'package:throttleiq/features/maintenance/presentation/widgets/maintenance_check_row.dart';
import 'package:throttleiq/features/poi_directory/data/repositories/saved_places_repository.dart';
import 'package:throttleiq/features/poi_directory/domain/entities/place_entity.dart';
import 'package:throttleiq/features/poi_directory/presentation/providers/places_provider.dart';
import 'package:throttleiq/features/poi_directory/presentation/providers/saved_places_provider.dart';
import 'package:throttleiq/features/poi_directory/presentation/screens/places_list_screen.dart';
import 'package:throttleiq/features/profile/domain/entities/user_profile_entity.dart';
import 'package:throttleiq/features/profile/presentation/providers/profile_providers.dart';
import 'package:throttleiq/features/profile/presentation/screens/user_profile_screen.dart';
import 'package:throttleiq/features/ride/domain/entities/ride_entity.dart';
import 'package:throttleiq/features/ride/presentation/providers/jam_label_provider.dart';
import 'package:throttleiq/features/ride/presentation/providers/live_ride_places_provider.dart';
import 'package:throttleiq/features/ride/presentation/providers/ride_recording_provider.dart';
import 'package:throttleiq/features/ride/presentation/screens/active_ride_screen.dart';
import 'package:throttleiq/features/ride/presentation/screens/record_screen.dart';
import 'package:throttleiq/features/social/presentation/providers/follow_providers.dart';
import 'package:throttleiq/features/social/presentation/providers/notification_providers.dart';
import 'package:throttleiq/features/social/presentation/screens/social_screen.dart';
import 'package:throttleiq/features/stats/presentation/providers/badge_sync_provider.dart';
import 'package:throttleiq/features/stats/presentation/providers/rider_stats_provider.dart';
import 'package:throttleiq/features/stats/presentation/screens/stats_screen.dart';
import 'package:throttleiq/l10n/app_localizations.dart';
import 'package:throttleiq/shared/widgets/app_shell.dart';
import 'package:throttleiq/shared/widgets/app_tile_layer.dart';

import 'key_screens.dart';

const _out = String.fromEnvironment('TOUR_OUT', defaultValue: '/tmp/tour');
const _tiles = String.fromEnvironment('TOUR_TILES');

const _lat = 23.7805, _lng = 90.4070;
final _now = DateTime.now();

class _User extends Fake implements User {
  @override
  String get uid => 'demo';
  @override
  String? get displayName => 'Demo Rider';
  @override
  String? get photoURL => null;
  @override
  String? get email => null;
}

class _Auth extends Fake implements FirebaseAuth {
  @override
  User? get currentUser => _User();
  @override
  Stream<User?> authStateChanges() => Stream.value(currentUser);
}

final double _totalM = _rides.fold(0, (sum, r) => sum + r.distanceM);

final _bike = BikeEntity(
  id: 'b1',
  userId: 'demo',
  brand: 'Bajaj',
  model: 'Pulsar 150',
  year: 2023,
  cc: 150,
  isActive: true,
  odometerKm: 12000,
  odometerConfirmedAt: _now,
  totalDistanceM: _totalM,
  rideCount: 24,
  lastRideAt: _now.subtract(const Duration(days: 1)),
  createdAt: _now.subtract(const Duration(days: 200)),
);

final _rides = [
  for (var i = 0; i < 24; i++)
    RideEntity(
      id: 'r$i',
      userId: 'demo',
      bikeId: 'b1',
      startTime: _now.subtract(Duration(days: 1 + i * 3, hours: i % 5)),
      endTime: _now.subtract(Duration(days: 1 + i * 3, hours: i % 5)),
      status: RideStatus.completed,
      distanceM: 9000.0 + (i * 7 % 11) * 1500,
      avgSpeedMs: 7 + (i % 4) * 0.6,
      maxSpeedMs: 15 + (i % 5).toDouble(),
      durationSeconds: 1800 + (i % 6) * 240,
      movingSeconds: 1500 + (i % 6) * 220,
      hardBrakeCount: i % 3,
      rapidAccelCount: i % 2,
    ),
];

final _logs = [
  for (final (i, t) in [ServiceType.oilChange, ServiceType.chain].indexed)
    MaintenanceEntity(
      id: '$i',
      bikeId: 'b1',
      serviceType: t,
      date: _now.subtract(const Duration(days: 40)),
      odometerKm: 12100,
      createdAt: _now,
    ),
];

// No ratings or tags: their ★ and 🕐 come from the phone's system fonts, which
// a test doesn't have.
PlaceEntity _place(String id, String name, PlaceCategory category, double km) =>
    PlaceEntity(
      id: id,
      name: name,
      category: category,
      latitude: _lat + km * 0.009,
      longitude: _lng,
      geohash: '',
      address: '',
      phone: '+880 1700-000000',
      createdBy: 'demo',
      createdAt: _now,
    );

final _places = [
  _place('p1', 'Demo Fuel Station', PlaceCategory.fuel, 0.8),
  _place('p2', 'Demo Moto Workshop', PlaceCategory.garage, 1.6),
  _place('p3', 'Demo Tea Stall', PlaceCategory.recreation, 2.9),
];

final _forums = {
  for (final (id, name, brand) in [
    ('bajaj__pulsar_150', 'Bajaj Pulsar 150', 'bajaj'),
    ('maintenance', 'Maintenance', ''),
  ])
    id: ForumEntity(
      id: id,
      type: brand.isEmpty ? ForumType.general : ForumType.bikeModel,
      brand: brand,
      displayName: name,
      createdAt: _now,
    ),
};

ForumPostEntity _post(String id, String forum, ForumPostType type, String title,
        String body, int hoursAgo,
        {String? bike, int replies = 0}) =>
    ForumPostEntity(
      id: id,
      forumId: forum,
      userId: id,
      userName: 'Demo Rider',
      title: title,
      body: body,
      createdAt: _now.subtract(Duration(hours: hoursAgo)),
      postType: type,
      authorBike: bike,
      replyCount: replies,
      upvotes: replies + 2,
    );

final _posts = [
  _post(
      'a',
      'bajaj__pulsar_150',
      ForumPostType.troubleshoot,
      'Chain noise after rain',
      'It clicks at low speed since yesterday. Clean and lube first, or check '
          'the slack?',
      2,
      bike: 'Bajaj Pulsar 150 · 12,400 km',
      replies: 4),
  _post('b', 'maintenance', ForumPostType.diyGuide, 'Changing oil at home',
      'What you need, step by step, and where to take the old oil.', 5,
      replies: 6),
  _post('c', kAllRidersForumId, ForumPostType.general, 'Friday morning ride',
      'Who is in for a short ride and breakfast?', 9,
      replies: 3),
];

class _Recorder extends StateNotifier<RideRecordingState>
    implements RideRecordingNotifier {
  _Recorder(super.state);
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoPlaces extends StateNotifier<List<PlaceEntity>>
    implements LiveRidePlacesNotifier {
  _NoPlaces() : super(const []);
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Garage extends GarageNotifier {
  @override
  Future<List<BikeEntity>> build() async => [_bike];
}

class _Logs extends MaintenanceNotifier {
  @override
  Future<List<MaintenanceEntity>> build(String bikeId) async => _logs;
}

class _Configs extends MaintenanceConfigNotifier {
  @override
  Future<List<MaintenanceConfigEntity>> build(String bikeId) async =>
      configsFromTemplate(
          bikeId: 'b1', template: templateById('bajaj_pulsar_150'));
}

class _Profile extends MaintenanceProfileNotifier {
  @override
  Future<MaintenanceProfileEntity?> build(String bikeId) async =>
      MaintenanceProfileEntity(
        bikeId: 'b1',
        templateId: 'bajaj_pulsar_150',
        ridingProfile: RidingProfile.normal,
        onboardedAt: _now,
      );
}

class _Papers extends PaperworkNotifier {
  @override
  Future<List<PaperworkEntity>> build(String bikeId) async => const [];
}

class _Issues extends PrecheckIssuesNotifier {
  @override
  Future<List<PrecheckIssue>> build(String bikeId) async => const [];
}

class _Saved extends SavedPlacesRepository {
  @override
  Future<List<PlaceEntity>> savedPlaces(String userId) async => [_places[1]];
}

class _SavedTiles extends TileProvider {
  @override
  ImageProvider getImage(TileCoordinates c, TileLayer options) {
    final file = File('$_tiles/${c.z}_${c.x}_${c.y}.png');
    // ignore: avoid_print
    if (!file.existsSync()) print('missing tile ${c.z}/${c.x}/${c.y}');
    return FileImage(file);
  }
}

Future<void> _capture(WidgetTester tester, String name, Widget screen,
    {required String route, bool forumsOnly = false, String? openTab}) async {
  SharedPreferences.setMockInitialValues({
    ModuleOffersStore.goalsDoneAtKey: _now.millisecondsSinceEpoch,
    ModuleOffersStore.offerStageKey: 2,
    if (forumsOnly) 'module_community': 'forumsOnly',
  });
  tester.view.physicalSize = const Size(540, 1098);
  tester.view.devicePixelRatio = 540 / 390;
  addTearDown(tester.view.reset);

  databaseFactory = databaseFactoryFfi;
  final db = (await tester.runAsync(() async {
    final db = await databaseFactory.openDatabase(inMemoryDatabasePath,
        options: OpenDatabaseOptions(singleInstance: false));
    await DatabaseHelper.instance.createSchemaForTesting(db);
    return db;
  }))!;
  DatabaseHelper.overrideDatabaseForTesting(db);
  addTearDown(() => DatabaseHelper.overrideDatabaseForTesting(null));

  final riding = name == 'tour_cockpit';
  const here = LatLng(_lat, _lng);
  final recording = riding
      ? RideRecordingState(
          status: RecordingStatus.active,
          ride: _rides.first,
          currentSpeedMs: 11.7,
          maxSpeedMs: 16.2,
          distanceM: 6480,
          elapsed: const Duration(minutes: 14, seconds: 32),
          movingSeconds: 800,
          confidence: 92,
          currentPosition: here,
        )
      : const RideRecordingState();
  final profile = UserProfileEntity(
      uid: 'demo',
      displayName: 'Demo Rider',
      username: 'demo_rider',
      totalDistanceKm: _totalM / 1000,
      totalRides: _rides.length);
  final boundary = GlobalKey();
  final router = GoRouter(initialLocation: route, routes: [
    GoRoute(
      path: '/home/:tab',
      builder: (_, __) => AppShell(child: screen),
    ),
    // Pushed over the tabs, so it has its back button.
    GoRoute(path: '/', builder: (_, __) => const SizedBox(), routes: [
      GoRoute(path: 'profile', builder: (_, __) => screen),
      GoRoute(path: 'ride/active', builder: (_, __) => screen),
    ]),
  ]);

  // Tests draw shadows as solid outlines by default; a phone doesn't.
  debugDisableShadows = false;
  await tester.pumpWidget(RepaintBoundary(
    key: boundary,
    child: ProviderScope(
      overrides: [
        firestoreProvider.overrideWithValue(FakeFirebaseFirestore()),
        firebaseAuthProvider.overrideWithValue(_Auth()),
        currentUserProvider.overrideWithValue(_User()),
        rideRecordingProvider.overrideWith((ref) => _Recorder(recording)),
        liveRidePlacesProvider.overrideWith((ref) => _NoPlaces()),
        canLabelJamsProvider.overrideWithValue(false),
        unreadNotificationCountProvider.overrideWithValue(0),
        profileProvider.overrideWith((ref, uid) => Stream.value(profile)),
        myProfileProvider.overrideWith((ref) => Stream.value(profile)),
        followerCountProvider.overrideWith((ref, uid) async => 3),
        followingCountProvider.overrideWith((ref, uid) async => 5),
        blockedUsersProvider.overrideWith((ref) async => const <String>{}),
        followingUidsProvider
            .overrideWith((ref) => Stream.value(const <String>{})),
        garageProvider.overrideWith(_Garage.new),
        allBikesProvider.overrideWith((ref) async => [_bike]),
        riderStatsProvider.overrideWith(
            (ref) async => computeRiderStats(rides: _rides, bikes: [_bike])),
        badgeSyncProvider.overrideWith((ref) async {}),
        userFuelLogsProvider.overrideWith((ref) async => const []),
        maintenanceProvider.overrideWith(_Logs.new),
        maintenanceConfigProvider.overrideWith(_Configs.new),
        maintenanceProfileProvider.overrideWith(_Profile.new),
        isMaintenanceCustomizedProvider.overrideWith((ref, id) async => true),
        bikeUsageProvider.overrideWith((ref, id) async => const BikeUsage(
            UsageStats(
              avgDailyKm: 14,
              rideDistanceKm: 412,
              movingSeconds: 45000,
              durationSeconds: 54000,
            ),
            0)),
        paperworkProvider.overrideWith(_Papers.new),
        precheckIssuesProvider.overrideWith(_Issues.new),
        maintenanceMoneyProvider.overrideWith((ref, id) async =>
            computeMoney(logs: _logs, now: _now, distanceKm12m: 3000)),
        canOrderPartsProvider.overrideWithValue(false),
        savedPlacesRepositoryProvider.overrideWithValue(_Saved()),
        currentPositionProvider.overrideWith((ref) async => Position(
              latitude: _lat,
              longitude: _lng,
              timestamp: _now,
              accuracy: 5,
              altitude: 0,
              altitudeAccuracy: 0,
              heading: 0,
              headingAccuracy: 0,
              speed: 0,
              speedAccuracy: 0,
            )),
        nearbyPlacesProvider.overrideWith((ref, radius) async => _places),
        forumPostsProvider(kAllRidersForumId).overrideWith(
          (ref) async => ForumPostsFirstPage(
            sourceIds: [kAllRidersForumId],
            page: ForumPostsPage(posts: _posts, cursor: null, hasMore: false),
          ),
        ),
        forumPostsNotifierProvider(kAllRidersForumId)
            .overrideWith((ref) => ForumPostsNotifier(ref, _posts)),
        forumByIdProvider.overrideWith((ref, id) async => _forums[id]),
        forumsForGarageProvider
            .overrideWith((ref) async => [_forums['bajaj__pulsar_150']!]),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        // What a new install opens with.
        theme: AppTheme.build(AppAppearance.defaultAppearance),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: true),
          child: child!,
        ),
      ),
    ),
  ));
  Future<void> settle() async {
    // Database reads and image decoding run on the real clock.
    for (var i = 0; i < 10; i++) {
      await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)));
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  await settle();
  if (openTab != null) {
    await tester.tap(find.widgetWithText(Tab, openTab));
    await settle();
  }
  expect(tester.takeException(), isNull);
  await tester.runAsync(() async {
    final image = await (boundary.currentContext!.findRenderObject()!
            as RenderRepaintBoundary)
        .toImage(pixelRatio: 540 / 390);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$_out/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(png!.buffer.asUint8List());
  });
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 1));
  debugDisableShadows = true;
}

void main() {
  setUpAll(() async {
    await loadKeyScreenFonts();
    if (_tiles.isNotEmpty) AppTileLayer.tileProvider = _SavedTiles();
  });

  testWidgets(
      'record',
      (t) => _capture(t, 'tour_record', const RecordScreen(),
          route: '/home/record'));
  testWidgets(
      'profile',
      (t) => _capture(t, 'tour_profile', const UserProfileScreen(),
          route: '/profile'));
  testWidgets(
      'cockpit',
      (t) => _capture(t, 'tour_cockpit', const ActiveRideScreen(),
          route: '/ride/active'));
  testWidgets(
      'rides',
      (t) => _capture(t, 'tour_rides',
          const StatsScreen(initialTab: StatsScreen.analyticsTab),
          route: '/home/stats'));
  testWidgets(
      'garage',
      (t) => _capture(t, 'tour_garage', const GarageScreen(),
          route: '/home/profile'));
  testWidgets(
      'maintenance',
      (t) => _capture(
          t, 'tour_maintenance', const MaintenanceScreen(bikeId: 'b1'),
          route: '/home/maintenance'));
  testWidgets(
      'places',
      (t) => _capture(t, 'tour_places', const PlacesListScreen(),
          route: '/home/places'));
  testWidgets(
      'social',
      (t) => _capture(t, 'tour_social', const SocialScreen(),
          route: '/home/social', openTab: 'Forums'));
  testWidgets(
      'forums only',
      (t) => _capture(t, 'tour_forums', const SocialScreen(),
          route: '/home/social', forumsOnly: true));
}
