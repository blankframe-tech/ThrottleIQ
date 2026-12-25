// AudioDevice is marked experimental; it is the plugin's only route API.
// ignore_for_file: experimental_member_use

import 'dart:async';
import 'dart:io';

import 'package:audio_session/audio_session.dart';
import 'package:just_audio/just_audio.dart';

import '../utils/error_reporter.dart';

/// True only when nothing but the phone itself can be playing: anything
/// plugged in, paired or unrecognised may be in someone's ears.
bool playsOnLoudspeaker(Iterable<AudioDevice> devices) {
  final outputs = devices.where((d) => d.isOutput).map((d) => d.type).toSet();
  const phone = {
    AudioDeviceType.builtInSpeaker,
    AudioDeviceType.builtInSpeakerSafe,
    AudioDeviceType.builtInEarpiece,
    AudioDeviceType.telephony,
  };
  return outputs.contains(AudioDeviceType.builtInSpeaker) &&
      phone.containsAll(outputs);
}

/// The same Cloudinary clip, delivered about 8 dB louder. m4a because an
/// Android clip can be stored as mp4, and only audio is wanted back.
String louderClipUrl(String url) => url
    .replaceFirst('/video/upload/', '/video/upload/e_volume:200/')
    .replaceFirst(RegExp(r'\.\w+$'), '.m4a');

/// Plays a clip as loud as the phone allows on its own speaker, and leaves
/// headsets, earbuds and helmet intercoms at the rider's volume.
///
/// The clip itself is louder ([louderClipUrl]), and Android's media volume goes
/// to maximum while it plays. iOS has no API for the system volume.
class LoudspeakerBoost {
  LoudspeakerBoost({
    required this.devices,
    required this.changes,
    required this.dropGain,
    this.volume,
  });

  /// The phone's real audio devices and media volume.
  factory LoudspeakerBoost.forPlayer(
    AudioPlayer player,
  ) =>
      LoudspeakerBoost(
        // Asked fresh each time: devicesStream replays its last value, which
        // misses a headset that connected between two clips.
        devices: () async =>
            (await AudioSession.instance).getDevices(includeInputs: false),
        changes: () async* {
          yield* (await AudioSession.instance).devicesChangedEventStream;
        },
        volume: Platform.isAndroid ? const MediaVolume() : null,
        // The louder clip is already loaded: undo its gain.
        dropGain: () => player.setVolume(1 / 3),
      );

  final Future<Set<AudioDevice>> Function() devices;
  final Stream<void> Function() changes;
  final Future<void> Function() dropGain;
  final MediaVolume? volume;

  StreamSubscription<void>? _sub;
  bool _playing = false;
  bool _boosted = false;

  /// The rider's own speaker volume while it is turned up.
  int? _saved;

  /// Call before loading a clip. True when it should be played loud.
  Future<bool> start() async {
    _playing = true;
    await _guard(() async {
      _sub ??= changes().listen((_) => _guard(_onRouteChanged));
      if (playsOnLoudspeaker(await devices())) await _turnUp();
    });
    return _boosted;
  }

  /// Call when the clip ends, however it ended.
  Future<void> stop() async {
    _playing = false;
    // Android keeps a volume per output. With a headset now connected, writing
    // the saved value would change the headset, so wait for the speaker.
    // shortcut: if the app is killed before then the speaker stays turned up;
    // save the value to disk if riders report it.
    await _guard(() async {
      if (_saved == null || playsOnLoudspeaker(await devices())) {
        await _restore();
      }
    });
    _boosted = false;
  }

  Future<void> _onRouteChanged() async {
    if (!playsOnLoudspeaker(await devices())) {
      if (_boosted) await _dropGain();
    } else if (!_playing) {
      await _restore();
    }
  }

  /// The louder clip could not be loaded and the original plays instead, so
  /// there is no gain to undo.
  void clipIsPlain() => _boosted = false;

  Future<void> _turnUp() async {
    _boosted = true;
    final v = volume;
    if (v == null) return;
    final max = await v.max();
    final now = await v.current();
    if (now >= max) return;
    // A headset can connect during these calls, and the write goes to whatever
    // is playing now: look right before it and right after.
    if (!playsOnLoudspeaker(await devices())) return _dropGain();
    _saved ??= now;
    await v.set(max);
    if (playsOnLoudspeaker(await devices())) return;
    if (_boosted) await _dropGain();
    if (await v.current() == max) {
      _saved = null;
      await v.set(now);
    }
  }

  Future<void> _dropGain() async {
    _boosted = false;
    await _guard(dropGain);
  }

  Future<void> _restore() async {
    final saved = _saved;
    _saved = null;
    await _sub?.cancel();
    _sub = null;
    await _guard(() async {
      final v = volume;
      // Not at maximum any more: the rider moved it, so it is theirs.
      if (v == null || saved == null || await v.current() != await v.max()) {
        return;
      }
      await v.set(saved);
    });
  }

  /// A failed boost must never cost the rider the message.
  Future<void> _guard(Future<void> Function() action) async {
    try {
      await action();
    } catch (e, st) {
      reportSilently(e, st, where: 'loudspeakerBoost');
    }
  }
}

/// Android's media volume.
class MediaVolume {
  const MediaVolume();

  Future<int> current() =>
      AndroidAudioManager().getStreamVolume(AndroidStreamType.music);
  Future<int> max() =>
      AndroidAudioManager().getStreamMaxVolume(AndroidStreamType.music);
  Future<void> set(int value) => AndroidAudioManager().setStreamVolume(
      AndroidStreamType.music, value, const AndroidAudioVolumeFlags(0));
}
