import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/auth/presentation/screens/onboarding_tour_provider.dart';
import 'package:throttleiq/features/garage/presentation/providers/garage_provider.dart';
import 'package:throttleiq/features/profile/domain/entities/user_profile_entity.dart';
import 'package:throttleiq/features/profile/presentation/providers/profile_providers.dart';
import 'package:throttleiq/features/profile/presentation/screens/user_profile_screen.dart';
import 'package:throttleiq/features/social/presentation/providers/follow_providers.dart';
import 'package:throttleiq/features/social/presentation/providers/ride_feed_provider.dart';
import 'package:throttleiq/core/utils/rider_stats.dart';
import 'package:throttleiq/features/stats/presentation/providers/rider_stats_provider.dart';
import 'package:throttleiq/l10n/app_localizations.dart';
import 'package:throttleiq/l10n/app_localizations_en.dart';

class _FakeUser extends Fake implements User {
  @override
  String get uid => 'me';
}

/// #287: counts show numbers (0 too), and shared rides load only once the
/// rider opens them from the profile's button.
void main() {
  final en = AppLocalizationsEn();
  const rider = UserProfileEntity(uid: 'r2', displayName: 'Tanvir Ahmed');

  testWidgets('counts show, shared rides wait for the button', (tester) async {
    SharedPreferences.setMockInitialValues({});
    var sharedRideLoads = 0;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentUserProvider.overrideWithValue(_FakeUser()),
          followingUidsProvider.overrideWith((ref) => Stream.value(<String>{})),
          profileProvider.overrideWith((ref, uid) => Stream.value(rider)),
          riderBikesProvider.overrideWith((ref, uid) async => const []),
          riderSharedRidesProvider.overrideWith((ref, uid) async {
            sharedRideLoads++;
            return const [];
          }),
          followerCountProvider.overrideWith((ref, uid) async => 0),
          followingCountProvider.overrideWith((ref, uid) async => 12),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: UserProfileScreen(uid: 'r2'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // '0' is the followers count; the rides-logged card shows 0 too.
    expect(find.text('0'), findsNWidgets(2));
    expect(find.text('12'), findsOneWidget);
    expect(find.text('—'), findsNothing);

    expect(sharedRideLoads, 0);
    expect(find.text(en.noSharedRidesYet), findsNothing);
    final button = find.byKey(const Key('profile_shared_rides_button'));
    await tester.scrollUntilVisible(button, 200);
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(sharedRideLoads, 1);
    expect(find.text(en.noSharedRidesYet), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  // The tour's "Show me" opens /profile, outside the tab shell.
  // The Rides step sends the rider here too, on top of its own screen, where
  // "Back to tour" would pop to Rides and end the guide.
  for (final (uid, step, banner) in [
    (null, 'profile', findsOneWidget),
    (null, 'rides_stats', findsNothing),
    ('r2', 'profile', findsNothing),
  ]) {
    testWidgets('tour banner on profile ${uid ?? 'me'}, step $step',
        (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            currentUserProvider.overrideWithValue(_FakeUser()),
            activeTourGuideProvider.overrideWith((ref) => TourGuideState(
                currentSlideIndex: 4,
                totalSlides: 9,
                featureKey: step,
                title: 'Your rider profile')),
            followingUidsProvider
                .overrideWith((ref) => Stream.value(<String>{})),
            profileProvider.overrideWith((ref, uid) => Stream.value(rider)),
            riderBikesProvider.overrideWith((ref, uid) async => const []),
            allBikesProvider.overrideWith((ref) async => const []),
            riderStatsProvider
                .overrideWith((ref) async => RiderStatsSummary.empty),
            followerCountProvider.overrideWith((ref, uid) async => 0),
            followingCountProvider.overrideWith((ref, uid) async => 0),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: UserProfileScreen(uid: uid),
          ),
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const ValueKey('tour-banner')), banner);
      await tester.pumpWidget(const SizedBox());
    });
  }
}
