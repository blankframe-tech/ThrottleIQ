import 'dart:async';

import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' show User;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:throttleiq/core/services/app_update_gate.dart';
import 'package:throttleiq/core/theme/app_theme.dart';
import 'package:throttleiq/core/theme/app_theme_style.dart';
import 'package:throttleiq/core/theme/theme_style_provider.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/ride/presentation/providers/ride_recording_provider.dart';
import 'package:throttleiq/features/social/data/repositories/group_ride_repository.dart';
import 'package:throttleiq/features/social/presentation/providers/group_ride_providers.dart';
import 'package:throttleiq/features/social/presentation/screens/group_ride_map_screen.dart';
import 'package:throttleiq/features/social/presentation/widgets/share_group_ride_code_sheet.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

import '../../fake_last_known.dart';

class _User extends Fake implements User {
  _User(this.uid);
  @override
  final String uid;
  @override
  String? get displayName => uid;
  @override
  String? get photoURL => null;
}

class _Recorder extends StateNotifier<RideRecordingState>
    implements RideRecordingNotifier {
  _Recorder(LatLng? position)
      : super(RideRecordingState(currentPosition: position));

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  // The screen's upload service reaches for the default Firebase app.
  TestWidgetsFlutterBinding.ensureInitialized();
  setupFirebaseCoreMocks();
  setUpAll(() => Firebase.initializeApp());

  late FakeFirebaseFirestore fs;

  Future<void> pumpMap(WidgetTester tester,
      {String uid = 'c',
      String status = 'active',
      LatLng? position = const LatLng(23.8, 90.4)}) async {
    fs = FakeFirebaseFirestore();
    final now = DateTime.now();
    await fs.doc('groupRides/g').set({
      'creatorId': 'c',
      'creatorName': 'Cara',
      'name': 'Tour',
      'startTime': now,
      'createdAt': now,
      'lastActiveAt': now,
      'status': status,
      'memberIds': ['c', 'm'],
      'joinCode': 'ABC234',
    });
    for (final (id, name) in [('c', 'Cara'), ('m', 'Mina')]) {
      await fs.doc('groupRides/g/members/$id').set({
        'userId': id,
        'userName': name,
        'status': 'joined',
        'joinedAt': now
      });
    }
    final router = GoRouter(initialLocation: '/group-ride/g', routes: [
      GoRoute(
          path: '/group-ride/:id',
          builder: (_, __) => const GroupRideMapScreen(groupRideId: 'g')),
      GoRoute(
          path: '/home/record',
          builder: (_, __) => const Scaffold(body: Text('record screen'))),
    ]);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        groupRideRepositoryProvider
            .overrideWithValue(GroupRideRepository.withFirestore(fs)),
        currentUserProvider.overrideWithValue(_User(uid)),
        rideRecordingProvider.overrideWith((ref) => _Recorder(position)),
        groupRideLocationConsentProvider.overrideWith((ref) => {'g'}),
      ],
      child: MaterialApp.router(
        theme: AppTheme.build(
            const AppAppearance(family: AppThemeFamily.neoWhite)),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ));
    await settle(tester);
  }

  testWidgets('before any position, opens where the phone last was',
      (tester) async {
    FakeLastKnown.install(14.6, 121);
    await pumpMap(tester, position: null);
    final map = tester.widget<FlutterMap>(find.byType(FlutterMap));
    expect(map.mapController!.camera.center, const LatLng(14.6, 121));
    expect(
        tester.widget<MarkerLayer>(find.byType(MarkerLayer)).markers, isEmpty);
    await unmount(tester);
  });

  testWidgets('only the creator can remove a rider', (tester) async {
    await pumpMap(tester, uid: 'm');
    await tester.longPress(find.text('Cara'));
    await settle(tester);
    expect(find.byType(AlertDialog), findsNothing);
    await unmount(tester);

    await pumpMap(tester);
    await tester.longPress(find.text('Mina'));
    await settle(tester);
    await tester.tap(find.text('Remove'));
    await settle(tester);

    final ride = (await fs.doc('groupRides/g').get()).data()!;
    expect(ride['memberIds'], ['c']);
    expect(ride['bannedIds'], ['m']);
    await unmount(tester);
  });

  testWidgets('a removed rider is told, and Leave just goes home',
      (tester) async {
    await pumpMap(tester, uid: 'm');
    await fs.doc('groupRides/g').update({
      'memberIds': ['c'],
      'bannedIds': ['m'],
    });
    await settle(tester);
    expect(find.text("The ride's creator removed you from this ride."),
        findsOneWidget);

    await fs.doc('groupRides/g/memberLocations/m').delete();
    await tester.pump(const Duration(minutes: 3));
    await tester.tap(find.text('Leave'));
    await settle(tester);
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text('record screen'), findsOneWidget);
    expect((await fs.collection('groupRides/g/memberLocations').get()).docs,
        isEmpty);
    await unmount(tester);
  });

  testWidgets('the creator is told that leaving ends the ride', (tester) async {
    await pumpMap(tester);
    await tester.tap(find.text('Leave'));
    await settle(tester);
    expect(find.text('End group ride for everyone?'), findsOneWidget);
    await unmount(tester);

    await pumpMap(tester, uid: 'm');
    await tester.tap(find.text('Leave'));
    await settle(tester);
    expect(find.text('Leave group ride?'), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('an ended ride says so and has a way out', (tester) async {
    await pumpMap(tester, uid: 'm', status: 'completed');
    expect(find.text('This ride has already ended.'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await settle(tester);
    expect(find.text('record screen'), findsOneWidget);
    expect((await fs.collection('groupRides/g/memberLocations').get()).docs,
        isEmpty);
    await unmount(tester);
  });

  testWidgets('the shared code carries the install link and says it was copied',
      (tester) async {
    String? shared;
    final messenger = tester.binding.defaultBinaryMessenger;
    const share = MethodChannel('dev.fluttercommunity.plus/share');
    messenger.setMockMethodCallHandler(share, (call) async {
      shared = (call.arguments as Map)['text'] as String;
      return '';
    });
    addTearDown(() => messenger.setMockMethodCallHandler(share, null));
    await tester.pumpWidget(MaterialApp(
      theme:
          AppTheme.build(const AppAppearance(family: AppThemeFamily.neoWhite)),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(
          body: ShareGroupRideCodeSheet(code: 'ABC234', rideName: 'Tour')),
    ));
    await tester.pump();

    await tester.tap(find.byIcon(Icons.ios_share));
    await tester.tap(find.byIcon(Icons.copy_outlined));
    await tester.pump();

    expect(shared, contains('ABC234'));
    expect(shared, contains(kInstallUrl));
    expect(find.text('Code copied to clipboard'), findsOneWidget);
  });

  testWidgets('letting go while the mic is starting stops it', (tester) async {
    final calls = <String>[];
    final started = Completer<void>();
    final messenger = tester.binding.defaultBinaryMessenger;
    void mock(String name, Future<Object?> Function(MethodCall) handler) {
      final channel = MethodChannel(name);
      messenger.setMockMethodCallHandler(channel, handler);
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    }

    // 1 is PermissionStatus.granted.
    mock('flutter.baseflow.com/permissions/methods', (_) async => 1);
    mock('com.ryanheise.audio_session', (_) async => null);
    mock('com.ryanheise.av_audio_session', (_) async => null);
    mock('com.ryanheise.android_audio_manager', (_) async => true);
    mock('plugins.flutter.io/path_provider', (_) async => '.');
    mock('com.llfbandit.record/messages', (call) async {
      calls.add(call.method);
      if (call.method == 'start') await started.future;
      return null;
    });

    await pumpMap(tester, uid: 'm');
    final press = await tester.press(find.byIcon(Icons.mic_none));
    await settle(tester);
    await press.up();
    started.complete();
    await settle(tester);

    expect(calls, containsAllInOrder(['start', 'stop']));
    await unmount(tester);
  });
}

/// Not pumpAndSettle: the screen has periodic timers.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 1));
}
