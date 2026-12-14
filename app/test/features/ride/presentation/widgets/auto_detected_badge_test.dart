import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:throttleiq/features/ride/domain/entities/ride_entity.dart';
import 'package:throttleiq/features/ride/presentation/widgets/auto_detected_badge.dart';
import 'package:throttleiq/features/ride/presentation/widgets/auto_tracking_tile.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

/// #261: the ride detail's "Auto-detected" mark, and the old Settings entry
/// point now leading to the Rides list.
void main() {
  RideEntity ride({required bool isAuto}) => RideEntity(
        id: 'r1',
        userId: 'u1',
        bikeId: 'b1',
        startTime: DateTime(2026, 12, 10, 8),
        endTime: DateTime(2026, 12, 10, 8, 30),
        distanceM: 6000,
        status: RideStatus.completed,
        isAuto: isAuto,
      );

  Widget host(Widget child) => MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child),
      );

  testWidgets('a recorded ride has no mark', (tester) async {
    await tester.pumpWidget(host(AutoDetectedBadge(ride: ride(isAuto: false))));
    expect(find.byKey(const Key('auto-detected-badge')), findsNothing);
  });

  testWidgets('tapping the mark opens the report sheet', (tester) async {
    await tester.pumpWidget(host(AutoDetectedBadge(ride: ride(isAuto: true))));
    expect(find.text('Auto-detected'), findsOneWidget);
    await tester.tap(find.byKey(const Key('auto-detected-badge')));
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsOneWidget);
  });

  testWidgets('Settings row opens the Rides list', (tester) async {
    final router = GoRouter(routes: [
      GoRoute(
          path: '/',
          builder: (_, __) => const Scaffold(body: AutoTrackingTile())),
      GoRoute(path: '/rides/all', builder: (_, __) => const Text('all rides')),
    ]);
    await tester.pumpWidget(ProviderScope(
      child: MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('auto-tracking-see-rides')));
    await tester.pumpAndSettle();
    expect(find.text('all rides'), findsOneWidget);
  });
}
