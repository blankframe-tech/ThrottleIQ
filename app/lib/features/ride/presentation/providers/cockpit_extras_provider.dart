import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/calculators/voice_coach_cue.dart';

import '../../domain/calculators/lap_detector.dart';
import 'ride_recording_provider.dart';

/// The lean and G gauges in the cockpit. Session-only: they cover map space.
final leanGaugesProvider = StateProvider<bool>((ref) => false);

const String _prefsVoiceCoach = 'settings_voice_coach';

/// Spoken cues (overspeed, break, lean milestones). Off by default.
final voiceCoachProvider = StateNotifierProvider<VoiceCoachNotifier, bool>(
    (ref) => VoiceCoachNotifier());

class VoiceCoachNotifier extends StateNotifier<bool> {
  VoiceCoachNotifier() : super(false) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getBool(_prefsVoiceCoach);
    if (saved != null && mounted) state = saved;
  }

  Future<void> setEnabled(bool on) async {
    state = on;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_prefsVoiceCoach, on);
  }
}

const String _prefsVoiceCoachCues = 'settings_voice_coach_cues';

/// Which warnings the coach speaks. All of them until the rider unticks some.
final voiceCoachCuesProvider =
    StateNotifierProvider<VoiceCoachCuesNotifier, Set<CoachCue>>(
        (ref) => VoiceCoachCuesNotifier());

class VoiceCoachCuesNotifier extends StateNotifier<Set<CoachCue>> {
  VoiceCoachCuesNotifier() : super({...CoachCue.values}) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_prefsVoiceCoachCues);
    if (saved != null && mounted) {
      state = CoachCue.values.where((c) => saved.contains(c.name)).toSet();
    }
  }

  Future<void> set(CoachCue cue, bool on) async {
    state = on ? {...state, cue} : ({...state}..remove(cue));
    final prefs = await SharedPreferences.getInstance();
    await prefs
        .setStringList(_prefsVoiceCoachCues, [for (final c in state) c.name]);
  }
}

typedef LapState = ({List<Duration> laps, Duration? best});

/// Laps for the ride in progress; null while the timer is off.
final lapTimerProvider =
    StateNotifierProvider<LapTimerNotifier, LapState?>(LapTimerNotifier.new);

class LapTimerNotifier extends StateNotifier<LapState?> {
  LapTimerNotifier(this._ref) : super(null) {
    _ref.listen(rideRecordingProvider, (previous, next) {
      final detector = _detector;
      if (detector == null) return;
      if (next.status == RecordingStatus.idle) {
        stop();
        return;
      }
      final at = next.currentPosition;
      if (next.status != RecordingStatus.active || at == null) return;
      // Only a new fix can cross the line; a timer tick repeats the last one.
      if (identical(previous?.currentPosition, at)) return;
      if (detector.add(at.latitude, at.longitude, _rideTime)) _publish();
    });
  }

  final Ref _ref;
  LapDetector? _detector;

  /// Drops the start/finish line at the current position. False without a fix.
  bool start() {
    final ride = _ref.read(rideRecordingProvider);
    final at = ride.currentPosition;
    if (at == null) return false;
    _detector = LapDetector(lat: at.latitude, lng: at.longitude, at: _rideTime);
    _publish();
    return true;
  }

  Duration get _rideTime =>
      _ref.read(rideRecordingProvider.notifier).activeRideTime;

  void stop() {
    _detector = null;
    state = null;
  }

  void _publish() =>
      state = (laps: List.of(_detector!.laps), best: _detector!.best);
}
