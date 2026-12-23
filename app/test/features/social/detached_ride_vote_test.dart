import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/auth/presentation/providers/auth_provider.dart';
import 'package:throttleiq/features/social/data/repositories/ride_share_repository.dart';
import 'package:throttleiq/features/social/presentation/providers/ride_feed_provider.dart';

class _Me extends Fake implements User {
  @override
  String get uid => 'me';
}

class _Repo extends Fake implements RideShareRepository {
  final votes = <String>[];
  Object? failure;

  @override
  Future<void> vote(String rideId, String userId, int value) async {
    if (failure != null) throw failure!;
    votes.add('$rideId:$userId:$value');
  }
}

/// A ride opened from a profile or My Shared Rides is not in the loaded feed;
/// its vote used to be dropped without a word.
void main() {
  test('a vote on a ride the feed does not hold is still written', () async {
    final repo = _Repo();
    RideShareRepository.instanceForTest = repo;
    final container = ProviderContainer(overrides: [
      currentUserProvider.overrideWithValue(_Me()),
      rideFeedNotifierProvider
          .overrideWith((ref) => RideFeedNotifier.seeded(ref, const [])),
    ]);
    addTearDown(container.dispose);
    final notifier = container.read(rideFeedNotifierProvider.notifier);

    expect(await notifier.vote('older', 1), isNull);
    expect(repo.votes, ['older:me:1']);

    repo.failure = StateError('denied');
    expect(await notifier.vote('older', 1), isA<StateError>());
  });
}
