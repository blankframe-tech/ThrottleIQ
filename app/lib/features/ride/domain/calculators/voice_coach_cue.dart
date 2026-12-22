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
}) {
  if (alert != previousAlert) {
    if (alert == RideAlert.overspeed) {
      return (cue: CoachCue.overspeed, deg: null);
    }
    if (alert == RideAlert.fatigue) {
      return (cue: CoachCue.takeABreak, deg: null);
    }
  }
  final before = previousMaxLeanDeg ?? 0;
  final now = maxLeanDeg ?? 0;
  for (final m in kLeanMilestonesDeg.reversed) {
    if (before < m && now >= m) return (cue: CoachCue.leanMilestone, deg: m);
  }
  return null;
}
