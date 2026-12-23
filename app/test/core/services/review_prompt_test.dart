import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/services/review_prompt.dart';

void main() {
  final now = DateTime(2026, 12, 23);
  bool due({int rides = 3, bool crashed = false, int? daysAgo}) => isReviewDue(
        completedRides: rides,
        crashed: crashed,
        now: now,
        lastAsked:
            daysAgo == null ? null : now.subtract(Duration(days: daysAgo)),
      );

  test('asks from the third ride, never for a crash, once per 120 days', () {
    expect(due(), isTrue);
    expect(due(rides: 2), isFalse);
    expect(due(crashed: true), isFalse);
    expect(due(daysAgo: 119), isFalse);
    expect(due(daysAgo: 120), isTrue);
  });

  test('not with a fall pending or confirmed', () {
    Map<String, Object?> row(int tier, [String? label]) =>
        {'tier': tier, 'label': label};
    expect(hasOpenOrFallImpact([]), isFalse);
    expect(hasOpenOrFallImpact([row(0), row(2, 'bump')]), isFalse);
    expect(hasOpenOrFallImpact([row(1)]), isTrue);
    for (final label in ['crash', 'fall', 'missed']) {
      expect(hasOpenOrFallImpact([row(2, label)]), isTrue, reason: label);
    }
  });
}
