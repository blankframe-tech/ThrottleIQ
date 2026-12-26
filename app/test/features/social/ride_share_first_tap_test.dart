import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:throttleiq/core/cloud/outbox_service.dart';
import 'package:throttleiq/core/database/database_helper.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/garage/presentation/providers/garage_provider.dart';
import 'package:throttleiq/features/ride/domain/entities/ride_entity.dart';
import 'package:throttleiq/features/ride/presentation/providers/ride_recording_provider.dart';
import 'package:throttleiq/features/social/presentation/providers/ride_feed_provider.dart';
import 'package:throttleiq/features/social/presentation/screens/ride_share_screen.dart';
import 'package:throttleiq/l10n/app_localizations.dart';
import 'package:throttleiq/shared/widgets/ride_route_map.dart';

class _Me extends Fake implements User {
  @override
  String get uid => 'me';
  @override
  String? get displayName => 'Me';
  @override
  String? get photoURL => null;
}

class _Outbox extends Fake implements OutboxService {
  final shared = <String>[];

  @override
  Future<bool> enqueueShareRide({
    required String rideId,
    required String userId,
    required String userName,
    required String userPhotoUrl,
    required String bikeId,
    required String bikeName,
    required String bikeType,
    required DateTime rideDate,
    required double distanceKm,
    required int durationSeconds,
    int? movingSeconds,
    required double maxSpeedKmh,
    required List<LatLng> polyline,
    required String audience,
    List<String> localPhotoPaths = const [],
    List<String> uploadedPhotoUrls = const [],
    String? routeId,
    String? caption,
    int? hardBrakeCount,
    int? rapidAccelCount,
    int? highJerkCount,
    bool attemptNow = true,
  }) async {
    shared.add(rideId);
    return true;
  }
}

/// Straight after "End ride + Share" nothing has read the ride yet: the first
/// tap used to do nothing, and the feed then lacked the new post.
void main() {
  sqfliteFfiInit();
  late Database db;

  setUp(() async {
    db = await databaseFactoryFfiNoIsolate.openDatabase(inMemoryDatabasePath);
    await DatabaseHelper.instance.createSchemaForTesting(db);
    DatabaseHelper.overrideDatabaseForTesting(db);
    for (var i = 0; i < 5; i++) {
      await db.insert('ride_points', {
        'ride_id': 'r1',
        'lat': 23.8 + i * 0.001,
        'lng': 90.4,
        'timestamp': DateTime(2026, 12, 22, 8, 0, i).toIso8601String(),
        'speed_ms': 5.0,
      });
    }
  });

  tearDown(() async {
    DatabaseHelper.overrideDatabaseForTesting(null);
    await db.close();
  });

  testWidgets('one tap shares a ride that is still loading', (tester) async {
    final outbox = _Outbox();
    var feedBuilds = 0;
    final router = GoRouter(initialLocation: '/share', routes: [
      GoRoute(
          path: '/share',
          builder: (_, __) => const RideShareScreen(rideId: 'r1')),
      GoRoute(
          path: '/home/social',
          builder: (_, __) => Consumer(builder: (_, ref, __) {
                ref.watch(rideFeedNotifierProvider);
                return const Scaffold();
              })),
    ]);
    final container = ProviderContainer(overrides: [
      currentUserProvider.overrideWithValue(_Me()),
      rideDetailProvider('r1').overrideWith((ref) => Future.delayed(
          const Duration(milliseconds: 200),
          () => RideEntity(
              id: 'r1',
              userId: 'me',
              bikeId: 'b1',
              startTime: DateTime(2026, 12, 22)))),
      allBikesProvider.overrideWith((ref) async => []),
      outboxServiceProvider.overrideWithValue(outbox),
      rideFeedNotifierProvider.overrideWith((ref) {
        feedBuilds++;
        return RideFeedNotifier.seeded(ref, const []);
      }),
    ]);
    addTearDown(container.dispose);
    // The Social tab was opened earlier in the session.
    container.read(rideFeedNotifierProvider);

    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    // The preview never draws the raw track (here the trim cannot run).
    expect(
        tester
            .widget<RideRouteMap>(
                find.byType(RideRouteMap, skipOffstage: false))
            .polyline,
        isEmpty);

    final button = find.byType(ElevatedButton);
    await tester.scrollUntilVisible(button, 300,
        scrollable: find.byType(Scrollable).first);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(outbox.shared, ['r1']);
    expect(feedBuilds, 2, reason: 'the held feed is fetched again');
  });
}
