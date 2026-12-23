import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/profile/presentation/providers/profile_providers.dart';
import 'package:throttleiq/features/social/domain/entities/shared_ride_entity.dart';
import 'package:throttleiq/features/social/presentation/providers/ride_feed_provider.dart';
import 'package:throttleiq/features/social/presentation/screens/social_screen.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

class _Feed extends RideFeedNotifier {
  _Feed(Ref ref, FeedState initial) : super.seeded(ref, const []) {
    state = initial;
  }

  int loads = 0;
  int refreshes = 0;

  @override
  Future<void> loadMore() async => loads++;

  @override
  Future<void> refresh() async => refreshes++;
}

/// A feed whose held page has nothing to show: it must still be able to load
/// older pages and to be pulled to refresh.
void main() {
  Future<_Feed> pump(WidgetTester tester, {required bool hasMore}) async {
    late _Feed feed;
    await tester.pumpWidget(ProviderScope(
      overrides: [
        currentUserProvider.overrideWithValue(null),
        rideFeedNotifierProvider.overrideWith((ref) =>
            feed = _Feed(ref, FeedState(isLoading: false, hasMore: hasMore))),
        visibleFeedProvider.overrideWithValue(const <SharedRideEntity>[]),
        followingUidsProvider
            .overrideWith((ref) => Stream.value(const <String>{'friend'})),
        blockedUsersProvider.overrideWith((ref) async => const <String>{}),
      ],
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: SocialScreen(),
      ),
    ));
    await tester.pumpAndSettle();
    return feed;
  }

  testWidgets('an empty page with more behind it offers to load them',
      (tester) async {
    final feed = await pump(tester, hasMore: true);
    await tester.tap(find.text('Load more'));
    expect(feed.loads, 1);
  });

  testWidgets('no button once every page is loaded', (tester) async {
    await pump(tester, hasMore: false);
    expect(find.text('Load more'), findsNothing);
  });

  testWidgets('an empty feed can be pulled to refresh', (tester) async {
    final feed = await pump(tester, hasMore: false);
    await tester.fling(
        find.byType(CustomScrollView), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();
    expect(feed.refreshes, 1);
  });
}
