import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/ride/presentation/widgets/ride_actions_menu.dart';
import 'package:throttleiq/features/ride/presentation/widgets/phone_placement_selector.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/core/services/last_known_position.dart';
import 'package:throttleiq/features/poi_directory/domain/entities/place_entity.dart';
import 'package:throttleiq/features/ride/domain/calculators/event_detector.dart';
import 'package:throttleiq/features/ride/presentation/providers/live_ride_places_provider.dart';
import 'package:throttleiq/features/ride/presentation/providers/ride_recording_provider.dart';
import 'package:throttleiq/features/ride/presentation/screens/active_ride_screen.dart';
import 'package:throttleiq/l10n/app_localizations.dart';
import 'package:throttleiq/features/social/domain/entities/group_ride_entity.dart';
import 'package:throttleiq/features/social/presentation/providers/group_ride_providers.dart';

import '../../../../fake_last_known.dart';

/// The cockpit's controls against a fake recorder (§83.28): pause/resume,
/// end ride, discard, the crash gate and the idle redirect. The real notifier
/// needs GPS, sensors and a foreground service; the screen only needs its
/// state and the transition methods.
class _FakeRecorder extends StateNotifier<RideRecordingState>
    implements RideRecordingNotifier {
  _FakeRecorder(super.state);

  final calls = <String>[];

  @override
  Future<void> pauseRide() async {
    calls.add('pause');
    state = state.copyWith(status: RecordingStatus.paused);
  }

  @override
  Future<void> resumeRide() async {
    calls.add('resume');
    state = state.copyWith(status: RecordingStatus.active);
  }

  @override
  Future<void> cancelRide() async {
    calls.add('cancel');
    state = const RideRecordingState();
  }

  /// Idles the provider before returning, as the real one does.
  @override
  DateTime? get forgottenRideCutoff => null;

  @override
  Future<String?> stopRide({DateTime? endAt}) async {
    calls.add('stop');
    state = const RideRecordingState();
    return 'ride-1';
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The real one queries Firestore for nearby places.
class _NoPlaces extends StateNotifier<List<PlaceEntity>>
    implements LiveRidePlacesNotifier {
  _NoPlaces() : super(const []);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late _FakeRecorder recorder;

  Future<void> pump(WidgetTester tester, RideRecordingState initial,
      {Map<String, Object> prefs = const {},
      Size size = const Size(420, 900),
      Locale? locale,
      GroupRideEntity? groupRide}) async {
    SharedPreferences.setMockInitialValues(prefs);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    recorder = _FakeRecorder(initial);
    final router = GoRouter(
      initialLocation: '/ride/active',
      routes: [
        GoRoute(
            path: '/ride/active', builder: (_, __) => const ActiveRideScreen()),
        GoRoute(
            path: '/home/record',
            builder: (_, __) => const Scaffold(body: Text('Record tab'))),
        GoRoute(
            path: '/ride/summary/:id',
            builder: (_, s) =>
                Scaffold(body: Text('Summary ${s.pathParameters['id']}'))),
      ],
    );
    await tester.pumpWidget(ProviderScope(
      overrides: [
        rideRecordingProvider.overrideWith((ref) => recorder),
        liveRidePlacesProvider.overrideWith((ref) => _NoPlaces()),
        currentLiveGroupRideProvider.overrideWithValue(groupRide),
      ],
      child: MaterialApp.router(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ));
    await tester.pumpAndSettle();
  }

  const active = RideRecordingState(status: RecordingStatus.active);

  group('the map before the first fix', () {
    MapCamera camera(WidgetTester tester) => tester
        .widget<FlutterMap>(find.byType(FlutterMap))
        .mapController!
        .camera;
    int dots(WidgetTester tester) =>
        tester.widget<MarkerLayer>(find.byType(MarkerLayer)).markers.length;

    testWidgets('opens where the phone last was, without a rider dot',
        (tester) async {
      FakeLastKnown.install(14.6, 121);
      await pump(tester, active);
      expect(camera(tester).center, const LatLng(14.6, 121));
      expect(camera(tester).zoom, 17);
      expect(dots(tester), 0);
    });

    testWidgets('else on the world, and zooms in on the first fix',
        (tester) async {
      FakeLastKnown.install(null, null);
      await pump(tester, active);
      expect(camera(tester).center, worldViewCenter);
      expect(camera(tester).zoom, worldViewZoom);
      expect(dots(tester), 0);

      recorder.state =
          recorder.state.copyWith(currentPosition: const LatLng(6.5, 3.4));
      await tester.pumpAndSettle();
      expect(camera(tester).center, const LatLng(6.5, 3.4));
      expect(camera(tester).zoom, 17);
      expect(dots(tester), 1);
    });
  });

  testWidgets('Pause pauses the ride, then the same button resumes it',
      (tester) async {
    await pump(tester, active);
    expect(find.text('Resume'), findsNothing);
    expect(find.text('Ride kept from last time'), findsNothing);

    await tester.tap(find.text('Pause'));
    await tester.pumpAndSettle();
    expect(recorder.calls, ['pause']);
    expect(find.text('Resume'), findsOneWidget);
    expect(find.text('Pause'), findsNothing);

    await tester.tap(find.text('Resume'));
    await tester.pumpAndSettle();
    expect(recorder.calls, ['pause', 'resume']);
    expect(find.text('Pause'), findsOneWidget);
  });

  testWidgets('Pause is disabled while a transition is in flight (§90.C5)',
      (tester) async {
    await pump(
        tester,
        const RideRecordingState(
            status: RecordingStatus.active, transitionPending: true));
    final pause = tester.widget<ButtonStyleButton>(find.ancestor(
        of: find.text('Pause'), matching: find.bySubtype<ButtonStyleButton>()));
    expect(pause.onPressed, isNull);
    await tester.tap(find.text('Pause'), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(recorder.calls, isEmpty);
  });

  testWidgets('End Ride: a full hold stops the ride and opens its summary',
      (tester) async {
    await pump(tester, active);
    await tester.tap(find.text('End Ride'));
    await tester.pumpAndSettle();

    final g = await tester.startGesture(
        tester.getCenter(find.byKey(const Key('holdToEndButton'))));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1300));
    await g.up();
    await tester.pumpAndSettle();

    expect(recorder.calls, ['stop']);
    // Not the Record tab: stopRide() idles the provider first, and the idle
    // redirect must not win the race with the summary navigation.
    expect(find.text('Summary ride-1'), findsOneWidget);
    expect(find.text('Record tab'), findsNothing);
  });

  testWidgets('End Ride: "Keep riding" keeps recording', (tester) async {
    await pump(tester, active);
    await tester.tap(find.text('End Ride'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(OutlinedButton, 'Keep riding'));
    await tester.pumpAndSettle();

    expect(recorder.calls, isEmpty);
    expect(find.text('Pause'), findsOneWidget);
  });

  testWidgets('Discard ride: "Keep recording" keeps it', (tester) async {
    await pump(tester, active);
    await tester.tap(find.text('Discard ride'));
    await tester.pumpAndSettle();
    expect(find.text('Discard this ride?'), findsOneWidget);

    await tester.tap(find.text('Keep recording'));
    await tester.pumpAndSettle();
    expect(recorder.calls, isEmpty);
    expect(find.text('Discard this ride?'), findsNothing);
    expect(find.text('End Ride'), findsOneWidget);
  });

  testWidgets('Discard ride: confirming cancels it and returns to Record',
      (tester) async {
    await pump(tester, active);
    await tester.tap(find.text('Discard ride'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Discard'));
    await tester.pumpAndSettle();

    expect(recorder.calls, ['cancel']);
    expect(find.text('Record tab'), findsOneWidget);
  });

  testWidgets(
      'crash alerts are off (shadow mode): a detected crash shows no takeover',
      (tester) async {
    // SensorConstants.crashAlertsEnabled is false until tier 2 ships, so a
    // crashDetected state (e.g. restored off disk) must not cover the cockpit.
    await pump(
        tester,
        const RideRecordingState(
            status: RecordingStatus.active,
            crashDetected: true,
            crashCountdown: 42));
    expect(find.text('CRASH DETECTED'), findsNothing);
    expect(find.text("I'M OK"), findsNothing);

    await tester.tap(find.text('Pause'));
    await tester.pumpAndSettle();
    expect(recorder.calls, ['pause']);
  });

  testWidgets('the Indriyo mirror toggle is hidden until Indriyo is turned on',
      (tester) async {
    // Off by default (Settings → Advanced → Indriyo).
    await pump(tester, active);
    expect(find.byIcon(Icons.radar_rounded), findsNothing);
    expect(find.byTooltip('Indriyo mirror'), findsNothing);
  });

  testWidgets('a restored ride shows the "kept from last time" banner',
      (tester) async {
    await pump(
        tester,
        const RideRecordingState(
            status: RecordingStatus.paused, restoredFromPreviousSession: true));
    expect(find.text('Ride kept from last time'), findsOneWidget);
    expect(find.text('Resume'), findsOneWidget);
  });

  testWidgets('an idle recorder sends the rider back to Record',
      (tester) async {
    await pump(tester, const RideRecordingState());
    expect(find.text('Record tab'), findsOneWidget);
  });

  group('alert flash (#32)', () {
    const braking = RideRecordingState(
        status: RecordingStatus.active, activeAlert: RideAlert.hardBraking);
    final overlay = find.byKey(const Key('alertFlashOverlay'));

    testWidgets('on by default: hard braking flashes the map', (tester) async {
      await pump(tester, braking);
      expect(overlay, findsOneWidget);
    });

    testWidgets('turned off in Settings: no flash overlay', (tester) async {
      await pump(tester, braking, prefs: {'settings_alert_flash': false});
      expect(overlay, findsNothing);
      expect(find.text('Pause'), findsOneWidget);
    });
  });

  testWidgets('the G bar fills from its centre: accelerating goes right',
      (tester) async {
    await pump(
        tester,
        const RideRecordingState(
            status: RecordingStatus.active,
            imuAxisCalibrated: true,
            sensorAccelMs2: 3));
    final fill = tester.getRect(find.byKey(const Key('gforce_fill')));
    expect(fill.left, moreOrLessEquals(420 / 2, epsilon: 1));
    expect(fill.width, greaterThan(0));
  });

  testWidgets('in Urdu the G bar still fills towards the matching label',
      (tester) async {
    const locale = Locale('ur');
    final l10n = lookupAppLocalizations(locale);
    await pump(
        tester,
        const RideRecordingState(
            status: RecordingStatus.active,
            imuAxisCalibrated: true,
            sensorAccelMs2: 3),
        locale: locale);
    final fill = tester.getCenter(find.byKey(const Key('gforce_fill'))).dx;
    final accel = tester.getCenter(find.text(l10n.accelCaps)).dx;
    final brake = tester.getCenter(find.text(l10n.brakeCaps)).dx;
    expect((fill - accel).abs(), lessThan((fill - brake).abs()));
  });

  group('the top bar', () {
    // Indriyo on, so its mirror button would show in the full app.
    const prefs = {'indriyo_enabled': true};

    testWidgets('full app: phone placement, Share, Indriyo and the ⋮ menu',
        (tester) async {
      await pump(tester, active, prefs: prefs);
      expect(find.byType(PhonePlacementSelector), findsOneWidget);
      expect(find.byTooltip('Turn on & share live location'), findsOneWidget);
      expect(find.byTooltip('Indriyo mirror'), findsOneWidget);
      expect(find.byType(RideActionsMenu), findsOneWidget);
    });

    testWidgets('a small phone with large Bangla text on a group ride fits',
        (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pump(tester, active,
          prefs: prefs,
          size: const Size(360, 740),
          locale: const Locale('bn'),
          groupRide: GroupRideEntity(
              id: 'g1',
              creatorId: 'u1',
              creatorName: 'A',
              name: 'Ride',
              startTime: DateTime(2026, 12, 22),
              status: GroupRideStatus.active,
              createdAt: DateTime(2026, 12, 22)));

      expect(tester.takeException(), isNull);
      expect(find.byType(RideActionsMenu).hitTestable(), findsOneWidget);
      expect(find.byIcon(Icons.mic).hitTestable(), findsOneWidget);
    });

    testWidgets('Simple mode: only Share (and the ride timer)', (tester) async {
      await pump(tester, active, prefs: {...prefs, 'module_simple': true});
      expect(find.byTooltip('Turn on & share live location'), findsOneWidget);
      expect(find.byType(PhonePlacementSelector), findsNothing);
      expect(find.byTooltip('Indriyo mirror'), findsNothing);
      expect(find.byType(RideActionsMenu), findsNothing);
    });
  });
}
