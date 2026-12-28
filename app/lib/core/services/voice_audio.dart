import 'dart:io';

import 'package:audio_session/audio_session.dart';

import '../utils/error_reporter.dart';

/// Speech that plays over the rider's music: the music is turned down, not
/// stopped, and comes back when the last speaker lets go. The system picks how
/// far down; neither iOS nor Android lets an app choose.
class VoiceAudio {
  static int _holders = 0;

  /// The mic is open (hold to talk). Nothing may reconfigure the session then.
  static bool recording = false;

  static Future<void> acquire() async {
    _holders++;
    if (recording) return;
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration(
      avAudioSessionCategory: AVAudioSessionCategory.playback,
      avAudioSessionCategoryOptions: AVAudioSessionCategoryOptions.duckOthers,
      avAudioSessionMode: AVAudioSessionMode.defaultMode,
      // Said outright: otherwise the player keeps the phone-call attributes
      // set by the last recording, and Android uses the quiet earpiece.
      androidAudioAttributes: AndroidAudioAttributes(
        // Not speech: for speech, just_audio doubles the player volume after
        // every navigation prompt, undoing the cut for a headset.
        contentType: AndroidAudioContentType.music,
        usage: AndroidAudioUsage.media,
      ),
      androidAudioFocusGainType: AndroidAudioFocusGainType.gainTransientMayDuck,
    ));
    await session.setActive(true);
  }

  static Future<void> release() async {
    if (_holders > 0) _holders--;
    if (_holders > 0 || recording) return;
    try {
      final session = await AudioSession.instance;
      await session.setActive(
        false,
        avAudioSessionSetActiveOptions: Platform.isIOS
            ? AVAudioSessionSetActiveOptions.notifyOthersOnDeactivation
            : null,
      );
    } catch (e, st) {
      // Best-effort.
      reportSilently(e, st, where: 'voiceAudio.release');
    }
  }
}
