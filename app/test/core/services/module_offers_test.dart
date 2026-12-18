import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/core/services/module_offers.dart';

void main() {
  final t0 = DateTime.utc(2026, 12, 1, 10);

  group('offerDue', () {
    test('stage 0, day 6, opens 19, rides 4 returns none', () {
      expect(
        offerDue(
          now: t0.add(const Duration(days: 6)),
          goalsDoneAt: t0,
          opens: 19,
          rides: 4,
          stage: 0,
          anyOff: true,
        ),
        OfferDue.none,
      );
    });

    test('stage 0, day 7 exactly returns first', () {
      expect(
        offerDue(
          now: t0.add(const Duration(days: 7)),
          goalsDoneAt: t0,
          opens: 0,
          rides: 0,
          stage: 0,
          anyOff: true,
        ),
        OfferDue.first,
      );
    });

    test('stage 0, day 0, opens 20 returns first', () {
      expect(
        offerDue(
          now: t0,
          goalsDoneAt: t0,
          opens: 20,
          rides: 0,
          stage: 0,
          anyOff: true,
        ),
        OfferDue.first,
      );
    });

    test('stage 0, day 0, rides 5 returns first', () {
      expect(
        offerDue(
          now: t0,
          goalsDoneAt: t0,
          opens: 0,
          rides: 5,
          stage: 0,
          anyOff: true,
        ),
        OfferDue.first,
      );
    });

    test('stage 0, thresholds met, anyOff false returns finish', () {
      expect(
        offerDue(
          now: t0.add(const Duration(days: 10)),
          goalsDoneAt: t0,
          opens: 25,
          rides: 10,
          stage: 0,
          anyOff: false,
        ),
        OfferDue.finish,
      );
    });

    test('stage 1, rides 30, offer1 answered 6 days ago returns none (gap)',
        () {
      final now = t0.add(const Duration(days: 14));
      expect(
        offerDue(
          now: now,
          goalsDoneAt: t0,
          opens: 0,
          rides: 30,
          stage: 1,
          offer1AnsweredAt: now.subtract(const Duration(days: 6)),
          anyOff: true,
        ),
        OfferDue.none,
      );
    });

    test('stage 1, rides 30, offer1 answered 7 days ago returns second', () {
      final now = t0.add(const Duration(days: 14));
      expect(
        offerDue(
          now: now,
          goalsDoneAt: t0,
          opens: 0,
          rides: 30,
          stage: 1,
          offer1AnsweredAt: now.subtract(const Duration(days: 7)),
          anyOff: true,
        ),
        OfferDue.second,
      );
    });

    test('stage 1, day 29, opens 99, rides 29 returns none', () {
      expect(
        offerDue(
          now: t0.add(const Duration(days: 29)),
          goalsDoneAt: t0,
          opens: 99,
          rides: 29,
          stage: 1,
          offer1AnsweredAt: t0.add(const Duration(days: 7)),
          anyOff: true,
        ),
        OfferDue.none,
      );
    });

    test('stage 1, day 30, snooze in future returns none', () {
      final now = t0.add(const Duration(days: 30));
      expect(
        offerDue(
          now: now,
          goalsDoneAt: t0,
          opens: 0,
          rides: 0,
          stage: 1,
          offer1AnsweredAt: t0.add(const Duration(days: 7)),
          snoozeUntil: now.add(const Duration(minutes: 1)),
          anyOff: true,
        ),
        OfferDue.none,
      );
    });

    test('stage 1, day 30, snooze passed returns second', () {
      final now = t0.add(const Duration(days: 30));
      expect(
        offerDue(
          now: now,
          goalsDoneAt: t0,
          opens: 0,
          rides: 0,
          stage: 1,
          offer1AnsweredAt: t0.add(const Duration(days: 7)),
          snoozeUntil: now,
          anyOff: true,
        ),
        OfferDue.second,
      );
    });

    test('stage 1, missing offer1AnsweredAt returns none safely', () {
      expect(
        offerDue(
          now: t0.add(const Duration(days: 40)),
          goalsDoneAt: t0,
          opens: 200,
          rides: 50,
          stage: 1,
          offer1AnsweredAt: null,
          anyOff: true,
        ),
        OfferDue.none,
      );
    });

    test('stage 2, everything met returns none', () {
      expect(
        offerDue(
          now: t0.add(const Duration(days: 60)),
          goalsDoneAt: t0,
          opens: 500,
          rides: 100,
          stage: 2,
          offer1AnsweredAt: t0.add(const Duration(days: 7)),
          anyOff: true,
        ),
        OfferDue.none,
      );
    });
  });

  group('applyOfferAnswer', () {
    final now = DateTime.utc(2026, 12, 10, 12);
    final prevAnswered = DateTime.utc(2026, 12, 8, 9);

    test('offer 1 turn on advances to stage 1 and records answered time', () {
      final r = applyOfferAnswer(
        second: false,
        answer: OfferAnswer.turnOn,
        now: now,
      );
      expect(r.stage, 1);
      expect(r.offer1AnsweredAt, now);
      expect(r.snoozeUntil, isNull);
    });

    test('offer 1 not now / dismissed advances to stage 1', () {
      for (final ans in [OfferAnswer.notNow, OfferAnswer.dismissed]) {
        final r = applyOfferAnswer(second: false, answer: ans, now: now);
        expect(r.stage, 1);
        expect(r.offer1AnsweredAt, now);
        expect(r.snoozeUntil, isNull);
      }
    });

    test('offer 2 turn on finishes at stage 2', () {
      final r = applyOfferAnswer(
        second: true,
        answer: OfferAnswer.turnOn,
        now: now,
        offer1AnsweredAt: prevAnswered,
      );
      expect(r.stage, 2);
      expect(r.offer1AnsweredAt, prevAnswered);
      expect(r.snoozeUntil, isNull);
    });

    test('offer 2 dont ask again finishes at stage 2', () {
      final r = applyOfferAnswer(
        second: true,
        answer: OfferAnswer.dontAskAgain,
        now: now,
        offer1AnsweredAt: prevAnswered,
      );
      expect(r.stage, 2);
      expect(r.offer1AnsweredAt, prevAnswered);
      expect(r.snoozeUntil, isNull);
    });

    test('offer 2 remind week / dismissed stays stage 1 and snoozes 7 days',
        () {
      for (final ans in [OfferAnswer.remindWeek, OfferAnswer.dismissed]) {
        final r = applyOfferAnswer(
          second: true,
          answer: ans,
          now: now,
          offer1AnsweredAt: prevAnswered,
        );
        expect(r.stage, 1);
        expect(r.offer1AnsweredAt, prevAnswered);
        expect(r.snoozeUntil, now.add(kSnooze));
      }
    });
  });

  group('ModuleOffersStore', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('goalsDoneAt is null initially', () async {
      expect(await ModuleOffersStore.goalsDoneAt(), isNull);
    });

    test('markGoalsDone resets opens, stage, answeredAt and snoozeUntil',
        () async {
      await ModuleOffersStore.markGoalsDone(t0);
      await ModuleOffersStore.incrementOpens();
      await ModuleOffersStore.incrementOpens();
      await ModuleOffersStore.writeAnswer(
        stage: 1,
        offer1AnsweredAt: t0.add(const Duration(days: 7)),
        snoozeUntil: t0.add(const Duration(days: 14)),
      );

      final resetAt = t0.add(const Duration(days: 20));
      await ModuleOffersStore.markGoalsDone(resetAt);

      final state = await ModuleOffersStore.read();
      expect(state.goalsDoneAt, resetAt);
      expect(state.opens, 0);
      expect(state.stage, 0);
      expect(state.offer1AnsweredAt, isNull);
      expect(state.snoozeUntil, isNull);
    });

    test('incrementOpens x3 returns 3', () async {
      expect(await ModuleOffersStore.incrementOpens(), 1);
      expect(await ModuleOffersStore.incrementOpens(), 2);
      expect(await ModuleOffersStore.incrementOpens(), 3);
      final state = await ModuleOffersStore.read();
      expect(state.opens, 3);
    });

    test('writeAnswer clears snoozeUntil when null', () async {
      await ModuleOffersStore.writeAnswer(
        stage: 1,
        offer1AnsweredAt: t0,
        snoozeUntil: t0.add(const Duration(days: 7)),
      );
      await ModuleOffersStore.writeAnswer(stage: 2);
      final state = await ModuleOffersStore.read();
      expect(state.stage, 2);
      expect(state.offer1AnsweredAt, t0);
      expect(state.snoozeUntil, isNull);
    });
  });
}
