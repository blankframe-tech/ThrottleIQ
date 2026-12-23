import 'package:flutter/foundation.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/ride/domain/entities/impact_event_types.dart';
import '../database/daos/impact_event_dao.dart';
import '../database/daos/ride_dao.dart';
import '../utils/error_reporter.dart';

const kReviewAskedAtPrefKey = 'in_app_review_asked_at';
const kReviewMinRides = 3;
const kReviewCooldown = Duration(days: 120);

bool isReviewDue({
  required int completedRides,
  required bool crashed,
  required DateTime now,
  DateTime? lastAsked,
}) =>
    !crashed &&
    completedRides >= kReviewMinRides &&
    (lastAsked == null || now.difference(lastAsked) >= kReviewCooldown);

/// Whether a ride's impact rows rule out asking: a possible fall still waiting
/// for an answer (the question card is on the summary) or a crash or fall.
/// Shadow mode leaves such a ride's status "completed".
bool hasOpenOrFallImpact(List<Map<String, Object?>> impacts) =>
    impacts.any((e) {
      final label = ImpactLabel.fromWire(e['label'] as String?);
      return label?.isFall ?? (e['label'] == null && (e['tier'] as int) >= 1);
    });

/// Google Play's in-app review card, Android only, called when a just-saved
/// ride's summary opens. No question of our own first (Play policy), and Play
/// decides whether anything is shown at all.
Future<void> maybeAskForReview({
  required String userId,
  required String rideId,
  required bool crashed,
}) async {
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
  try {
    final prefs = await SharedPreferences.getInstance();
    final askedMs = prefs.getInt(kReviewAskedAtPrefKey);
    final now = DateTime.now();
    final due = isReviewDue(
      completedRides:
          await RideDao().countFinishedSince(userId, DateTime.utc(2000)),
      crashed: crashed ||
          hasOpenOrFallImpact(await ImpactEventDao().getForRide(rideId)),
      now: now,
      lastAsked:
          askedMs == null ? null : DateTime.fromMillisecondsSinceEpoch(askedMs),
    );
    if (!due) return;
    await prefs.setInt(kReviewAskedAtPrefKey, now.millisecondsSinceEpoch);
    await InAppReview.instance.requestReview();
  } catch (e, st) {
    reportSilently(e, st, where: 'reviewPrompt');
  }
}
