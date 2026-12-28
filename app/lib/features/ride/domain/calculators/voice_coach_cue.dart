import 'event_detector.dart';

/// What the voice coach says for one state change.
enum CoachCue { overspeed, takeABreak, leanMilestone }

const List<int> kLeanMilestonesDeg = [25, 35, 45];

/// The cue for going from the previous alert/peak lean to the next, or null.
({CoachCue cue, int? deg})? coachCue({
  required RideAlert previousAlert,
  required RideAlert alert,
  required double? previousMaxLeanDeg,
  required double? maxLeanDeg,
  Set<CoachCue> enabled = const {...CoachCue.values},
}) {
  if (alert != previousAlert) {
    if (alert == RideAlert.overspeed && enabled.contains(CoachCue.overspeed)) {
      return (cue: CoachCue.overspeed, deg: null);
    }
    if (alert == RideAlert.fatigue && enabled.contains(CoachCue.takeABreak)) {
      return (cue: CoachCue.takeABreak, deg: null);
    }
  }
  if (!enabled.contains(CoachCue.leanMilestone)) return null;
  final before = previousMaxLeanDeg ?? 0;
  final now = maxLeanDeg ?? 0;
  for (final m in kLeanMilestonesDeg.reversed) {
    if (before < m && now >= m) return (cue: CoachCue.leanMilestone, deg: m);
  }
  return null;
}
