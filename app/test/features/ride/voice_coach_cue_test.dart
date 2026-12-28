import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/ride/domain/calculators/event_detector.dart';
import 'package:throttleiq/features/ride/domain/calculators/voice_coach_cue.dart';

void main() {
  CoachCue? cue(RideAlert alert, Set<CoachCue> enabled, {double lean = 0}) =>
      coachCue(
        previousAlert: RideAlert.none,
        alert: alert,
        previousMaxLeanDeg: 0,
        maxLeanDeg: lean,
        enabled: enabled,
      )?.cue;

  test('each warning speaks only when ticked, in any combination', () {
    for (var bits = 0; bits < 8; bits++) {
      final on = {
        for (final c in CoachCue.values)
          if (bits & (1 << c.index) != 0) c
      };
      expect(cue(RideAlert.overspeed, on),
          on.contains(CoachCue.overspeed) ? CoachCue.overspeed : null);
      expect(cue(RideAlert.fatigue, on),
          on.contains(CoachCue.takeABreak) ? CoachCue.takeABreak : null);
      expect(cue(RideAlert.none, on, lean: 36),
          on.contains(CoachCue.leanMilestone) ? CoachCue.leanMilestone : null);
    }
  });

  test('an unticked alert does not swallow a ticked lean milestone', () {
    expect(cue(RideAlert.overspeed, {CoachCue.leanMilestone}, lean: 26),
        CoachCue.leanMilestone);
  });
}
