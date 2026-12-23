import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/social/data/repositories/ride_share_repository.dart';
import 'package:throttleiq/features/social/domain/entities/shared_ride_entity.dart';
import 'package:throttleiq/features/social/presentation/providers/ride_feed_provider.dart';

class _FakeUser extends Fake implements User {
  @override
  String get uid => 'me';
}

/// 25 public rides, paged as Firestore pages `createdAt` descending +
/// `startAfter(before)` + `limit` (fake_cloud_firestore can't page a
/// descending query).
class _Pages extends Fake implements RideShareRepository {
  final cursors = <DateTime?>[];
  final all = [
    for (var i = 24; i >= 0; i--)
      ride('r$i', createdAt: DateTime(2026, 9, 1, 0, i)),
  ];

  @override
  Future<List<SharedRideEntity>> getPublicRides(
      {int limit = 20, DateTime? before, bool hydrateVotes = true}) async {
    cursors.add(before);
    return all
        .where((r) => before == null || r.createdAt.isBefore(before))
        .take(limit)
        .toList();
  }

  @override
  Future<List<SharedRideEntity>> getSharedToMe(String uid,
          {int limit = 20, DateTime? before, bool hydrateVotes = true}) async =>
      const [];

  @override
  Future<List<SharedRideEntity>> getMyRides(String uid,
          {int limit = 20, DateTime? before, bool hydrateVotes = true}) async =>
      const [];

  @override
  Future<List<SharedRideEntity>> hydrateVotesFor(
          List<SharedRideEntity> rides) async =>
      rides;
}

SharedRideEntity ride(String id,
        {int upvotes = 0,
        int? myVote,
        int comments = 0,
        DateTime? createdAt}) =>
    SharedRideEntity(
      id: id,
      userId: 'rider-$id',
      userName: 'Rider $id',
      userPhotoUrl: '',
      bikeId: 'bike',
      bikeName: 'FZ-S',
      bikeType: 'commuter',
      rideDate: DateTime(2026, 9, 1),
      distanceKm: 10,
      durationSeconds: 600,
      maxSpeedKmh: 60,
      polyline: const [],
      createdAt: createdAt ?? DateTime(2026, 9, 1),
      upvotes: upvotes,
      myVote: myVote,
      comments: comments,
    );

/// The optimistic-update and paging-state behaviour of the feed notifier
/// (issues §83.20). The seeded constructor keeps this off Firestore.
void main() {
  late ProviderContainer container;

  setUp(() => container = ProviderContainer());
  tearDown(() => container.dispose());

  RideFeedNotifier seeded(List<SharedRideEntity> rides) {
    late RideFeedNotifier notifier;
    container = ProviderContainer(overrides: [
      rideFeedNotifierProvider.overrideWith((ref) {
        notifier = RideFeedNotifier.seeded(ref, rides);
        return notifier;
      }),
    ]);
    container.read(rideFeedNotifierProvider);
    return notifier;
  }

  group('FeedState', () {
    test('seeded feed is loaded and exhausted', () {
      final n = seeded([ride('a'), ride('b')]);
      expect(n.state.isLoading, isFalse);
      expect(n.state.hasMore, isFalse);
      expect(n.state.rides, hasLength(2));
    });

    test('copyWith clears the error only when asked', () {
      const s = FeedState(error: 'boom');
      expect(s.copyWith(isLoading: false).error, 'boom');
      expect(s.copyWith(clearError: true).error, isNull);
    });
  });

  group('optimistic comment count', () {
    test('increments only the targeted ride', () {
      final n = seeded([ride('a', comments: 2), ride('b', comments: 5)]);
      n.incrementCommentCount('a');
      expect(n.state.rides.firstWhere((r) => r.id == 'a').comments, 3);
      expect(n.state.rides.firstWhere((r) => r.id == 'b').comments, 5);
    });

    test('an unknown id leaves the feed untouched', () {
      final n = seeded([ride('a', comments: 2)]);
      n.incrementCommentCount('nope');
      expect(n.state.rides.single.comments, 2);
    });
  });

  test('"Load more" fetches the next page until the rides run out', () async {
    final pages = _Pages();
    RideShareRepository.instanceForTest = pages;
    final feed = ProviderContainer(overrides: [
      currentUserProvider.overrideWithValue(_FakeUser()),
      followingUidsProvider.overrideWith((ref) => Stream.value(const {})),
    ]);
    addTearDown(feed.dispose);
    final notifier = feed.read(rideFeedNotifierProvider.notifier);
    FeedState state() => feed.read(rideFeedNotifierProvider);
    await pumpEventQueue();

    expect(state().rides, hasLength(kFeedPageSize));
    await notifier.loadMore();
    expect(state().rides, hasLength(2 * kFeedPageSize));
    await notifier.loadMore();
    expect(
        state().rides.map((r) => r.id), [for (var i = 24; i >= 0; i--) 'r$i']);
    expect(state().hasMore, isFalse);
    // Each page starts after the oldest ride of the one before.
    expect(pages.cursors, [
      null,
      DateTime(2026, 9, 1, 0, 15),
      DateTime(2026, 9, 1, 0, 5),
    ]);
  });

  group('loadMore guards', () {
    test('does nothing once every source is exhausted', () async {
      // hasMore is false on a seeded feed, so this must return without
      // touching the repository — which would throw with no Firebase app.
      final n = seeded([ride('a')]);
      await n.loadMore();
      expect(n.state.rides, hasLength(1));
      expect(n.state.isLoadingMore, isFalse);
    });
  });
}
