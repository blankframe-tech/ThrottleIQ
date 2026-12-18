import 'package:shared_preferences/shared_preferences.dart';

const kOffer1 = (days: 7, opens: 20, rides: 5);
const kOffer2 = (days: 30, opens: 100, rides: 30);
const kOffer2MinGap = Duration(days: 7); // after offer 1 was answered
const kSnooze = Duration(days: 7); // "Remind me in a week"
const kOpenGap =
    Duration(minutes: 30); // a resume after this long counts as a new open

enum OfferDue { none, first, second, finish }

enum OfferAnswer { turnOn, notNow, remindWeek, dontAskAgain, dismissed }

typedef OfferState = ({
  DateTime? goalsDoneAt,
  int opens,
  int stage,
  DateTime? offer1AnsweredAt,
  DateTime? snoozeUntil,
});

typedef OfferAnswerResult = ({
  int stage,
  DateTime? offer1AnsweredAt,
  DateTime? snoozeUntil,
});

/// Pure scheduler decision for whether to show a "turn more on" offer.
///
/// Days, opens and rides are counted from [goalsDoneAt], so they accumulate
/// across both offers.
OfferDue offerDue({
  required DateTime now,
  required DateTime goalsDoneAt,
  required int opens,
  required int rides,
  required int stage,
  DateTime? offer1AnsweredAt,
  DateTime? snoozeUntil,
  required bool anyOff,
}) {
  if (stage >= 2) return OfferDue.none;
  if (!anyOff) return OfferDue.finish;

  final days = now.difference(goalsDoneAt).inDays;

  if (stage == 0) {
    final hit = days >= kOffer1.days ||
        opens >= kOffer1.opens ||
        rides >= kOffer1.rides;
    return hit ? OfferDue.first : OfferDue.none;
  }

  if (stage == 1) {
    if (offer1AnsweredAt == null) return OfferDue.none;
    if (now.isBefore(offer1AnsweredAt.add(kOffer2MinGap))) return OfferDue.none;
    if (snoozeUntil != null && now.isBefore(snoozeUntil)) return OfferDue.none;
    final hit = days >= kOffer2.days ||
        opens >= kOffer2.opens ||
        rides >= kOffer2.rides;
    return hit ? OfferDue.second : OfferDue.none;
  }

  return OfferDue.none;
}

/// Pure transition for how a rider's answer updates the offer state.
OfferAnswerResult applyOfferAnswer({
  required bool second,
  required OfferAnswer answer,
  required DateTime now,
  DateTime? offer1AnsweredAt,
}) {
  if (!second) {
    return (stage: 1, offer1AnsweredAt: now, snoozeUntil: null);
  }
  return switch (answer) {
    OfferAnswer.turnOn || OfferAnswer.dontAskAgain => (
        stage: 2,
        offer1AnsweredAt: offer1AnsweredAt,
        snoozeUntil: null,
      ),
    OfferAnswer.remindWeek || OfferAnswer.notNow || OfferAnswer.dismissed => (
        stage: 1,
        offer1AnsweredAt: offer1AnsweredAt,
        snoozeUntil: now.add(kSnooze),
      ),
  };
}

/// Device-local SharedPreferences store for goal picker completion and timed
/// offer state. No provider is needed; only `ModuleOffersHost` and the picker
/// save helper call it.
class ModuleOffersStore {
  ModuleOffersStore._();

  static const goalsDoneAtKey = 'module_goals_done_at';
  static const openCountKey = 'module_open_count';
  static const offerStageKey = 'module_offer_stage';
  static const offer1AnsweredAtKey = 'module_offer1_answered_at';
  static const offerSnoozeUntilKey = 'module_offer_snooze_until';

  static DateTime? _dateFromMs(int? ms) =>
      ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);

  static Future<DateTime?> goalsDoneAt() async {
    final prefs = await SharedPreferences.getInstance();
    return _dateFromMs(prefs.getInt(goalsDoneAtKey));
  }

  static Future<void> markGoalsDone(DateTime now) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(goalsDoneAtKey, now.millisecondsSinceEpoch);
    await prefs.setInt(openCountKey, 0);
    await prefs.setInt(offerStageKey, 0);
    await prefs.remove(offer1AnsweredAtKey);
    await prefs.remove(offerSnoozeUntilKey);
  }

  static Future<int> incrementOpens() async {
    final prefs = await SharedPreferences.getInstance();
    final next = (prefs.getInt(openCountKey) ?? 0) + 1;
    await prefs.setInt(openCountKey, next);
    return next;
  }

  static Future<OfferState> read() async {
    final prefs = await SharedPreferences.getInstance();
    return (
      goalsDoneAt: _dateFromMs(prefs.getInt(goalsDoneAtKey)),
      opens: prefs.getInt(openCountKey) ?? 0,
      stage: prefs.getInt(offerStageKey) ?? 0,
      offer1AnsweredAt: _dateFromMs(prefs.getInt(offer1AnsweredAtKey)),
      snoozeUntil: _dateFromMs(prefs.getInt(offerSnoozeUntilKey)),
    );
  }

  static Future<void> writeAnswer({
    required int stage,
    DateTime? offer1AnsweredAt,
    DateTime? snoozeUntil,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(offerStageKey, stage);
    if (offer1AnsweredAt != null) {
      await prefs.setInt(
        offer1AnsweredAtKey,
        offer1AnsweredAt.millisecondsSinceEpoch,
      );
    }
    if (snoozeUntil != null) {
      await prefs.setInt(
        offerSnoozeUntilKey,
        snoozeUntil.millisecondsSinceEpoch,
      );
    } else {
      await prefs.remove(offerSnoozeUntilKey);
    }
  }
}
