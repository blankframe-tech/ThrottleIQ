import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:throttleiq/app.dart';

Position _fix(DateTime at) => Position(
      latitude: 23.8,
      longitude: 90.4,
      timestamp: at,
      accuracy: 5,
      altitude: 0,
      altitudeAccuracy: 0,
      heading: 0,
      headingAccuracy: 0,
      speed: 0,
      speedAccuracy: 0,
    );

void main() {
  // issues §101.C5: authStateProvider is userChanges(), which also fires on
  // token refreshes and profile reloads. Only a uid change acts.
  group('authSideEffect', () {
    test('signing in', () {
      expect(authSideEffect(null, 'a'), AuthSideEffect.signedIn);
    });

    test('token refresh / profile reload for the same rider does nothing', () {
      expect(authSideEffect('a', 'a'), AuthSideEffect.none);
    });

    test('signing out', () {
      expect(authSideEffect('a', null), AuthSideEffect.signedOut);
    });

    test('an error emission does nothing', () {
      expect(authSideEffect('a', null, isError: true), AuthSideEffect.none);
      expect(authSideEffect(null, null, isError: true), AuthSideEffect.none);
    });

    test('switching accounts is a sign-in', () {
      expect(authSideEffect('a', 'b'), AuthSideEffect.signedIn);
    });

    test('still signed out does nothing', () {
      expect(authSideEffect(null, null), AuthSideEffect.none);
    });
  });

  group('shouldRefetchPosition', () {
    final now = DateTime(2026, 12, 22, 12);
    const failed = AsyncValue<Position>.error('denied', StackTrace.empty);
    bool refetch(AsyncValue<Position> p,
            [LocationPermission perm = LocationPermission.whileInUse]) =>
        shouldRefetchPosition(p, perm, now);

    test('never without permission, so resume cannot re-prompt', () {
      expect(refetch(failed, LocationPermission.denied), isFalse);
      expect(refetch(failed, LocationPermission.deniedForever), isFalse);
    });

    test('retries a failure once permission is there', () {
      expect(refetch(failed), isTrue);
      expect(refetch(failed, LocationPermission.always), isTrue);
    });

    test('keeps a recent fix, refreshes an old one', () {
      expect(
          refetch(
              AsyncValue.data(_fix(now.subtract(const Duration(minutes: 2))))),
          isFalse);
      expect(
          refetch(
              AsyncValue.data(_fix(now.subtract(const Duration(hours: 1))))),
          isTrue);
    });

    test('leaves a fetch in progress alone', () {
      expect(refetch(const AsyncValue.loading()), isFalse);
    });
  });

  test('isNewGoogleAccount', () {
    final t = DateTime.utc(2026, 12, 22);
    final later = t.add(const Duration(days: 3));
    expect(isNewGoogleAccount(['google.com'], t, t), isTrue);
    expect(isNewGoogleAccount(['google.com'], t, later), isFalse);
    expect(isNewGoogleAccount(['password'], t, t), isFalse);
    expect(isNewGoogleAccount(['google.com'], null, t), isFalse);
  });

  testWidgets('openSettingsOverHome leaves a way back', (tester) async {
    Widget page(String s) => Scaffold(body: Text(s));
    final router = GoRouter(
      initialLocation: '/home/places',
      routes: [
        for (final path in ['/home/places', '/home/record', '/settings'])
          GoRoute(path: path, builder: (_, __) => page(path)),
      ],
    );
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    openSettingsOverHome(router);
    await tester.pumpAndSettle();
    expect(find.text('/settings'), findsOneWidget);
    expect(router.canPop(), isTrue);
    router.pop();
    await tester.pumpAndSettle();
    expect(find.text('/home/record'), findsOneWidget);
  });

  // issues §101.C9: the fallback used the app's own context for l10n, which
  // has no Localizations ancestor, so the error screen itself threw.
  testWidgets('AppInitErrorScreen renders with no surrounding MaterialApp',
      (tester) async {
    await tester.pumpWidget(AppInitErrorScreen(error: StateError('kaput')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.textContaining('kaput'), findsOneWidget);
  });
}
