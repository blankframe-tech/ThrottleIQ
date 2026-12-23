import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/features/stats/data/badge_stats_counter.dart';

// Its own file: a fake Firestore swaps the FieldValue factory for the whole
// isolate, which breaks badge_stats_counter_test.dart's shape comparisons.
void main() {
  group('held badges are read once', () {
    late FakeFirebaseFirestore fs;
    late BadgeStatsCounter counter;

    setUp(() {
      SharedPreferences.setMockInitialValues({});
      fs = FakeFirebaseFirestore();
      counter = BadgeStatsCounter(firestore: fs);
    });

    Future<void> store(String id, {bool counted = true}) => fs
        .doc('users/rider-1/earnedBadges/$id')
        .set({'earnedAt': 1, if (counted) 'countedAt': 1});

    test('all counted: later checks come from the phone', () async {
      await store('km_100');
      await counter.fetchHeldBadges('rider-1');
      await store('km_500');

      expect((await counter.fetchHeldBadges('rider-1')).keys, ['km_100']);
    });

    test('an uncounted one keeps the server read', () async {
      await store('km_100', counted: false);
      await counter.fetchHeldBadges('rider-1');
      await store('km_500');

      expect(await counter.fetchHeldBadges('rider-1'), hasLength(2));
    });

    test("another phone's badge is not written again", () async {
      await store('km_100');
      await counter.fetchHeldBadges('rider-1');
      await store('km_500');

      await counter.recordEarnedBadge('rider-1', 'km_500');

      final doc = await fs.doc('users/rider-1/earnedBadges/km_500').get();
      expect(doc.data()!['earnedAt'], 1);
      expect((await counter.fetchHeldBadges('rider-1')).keys,
          containsAll(['km_100', 'km_500']));
    });
  });
}
