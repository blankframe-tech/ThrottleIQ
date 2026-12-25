import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/i18n/locale_provider.dart';
import '../../../../core/utils/error_reporter.dart';
import '../../domain/calculators/voice_coach_cue.dart';
import '../providers/cockpit_extras_provider.dart';
import '../providers/ride_recording_provider.dart';

/// Speaks [coachCue]s while a ride records. Sits at the app root so it keeps
/// talking when the cockpit is minimized.
class VoiceCoachListener extends ConsumerWidget {
  final Widget child;
  const VoiceCoachListener({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Only touch the recorder once a rider has switched the coach on. A
    // Stack keeps [child] mounted when the toggle flips.
    return Stack(
      fit: StackFit.passthrough,
      children: [
        child,
        if (ref.watch(voiceCoachProvider)) const _Speaker(),
      ],
    );
  }
}

class _Speaker extends ConsumerStatefulWidget {
  const _Speaker();

  @override
  ConsumerState<_Speaker> createState() => _SpeakerState();
}

class _SpeakerState extends ConsumerState<_Speaker> {
  // Created on the first cue: no plugin traffic for riders who leave it off.
  FlutterTts? _tts;

  Future<void> _say(String text, String languageCode) async {
    try {
      final tts = _tts ??= FlutterTts();
      await tts.setLanguage(
          (AppLocale.forCode(languageCode) ?? AppLocale.english).speechTag);
      await tts.speak(text);
    } catch (e, st) {
      reportSilently(e, st, where: 'voiceCoach.speak');
    }
  }

  @override
  void dispose() {
    final tts = _tts;
    if (tts != null) unawaited(tts.stop());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(
      rideRecordingProvider.select((s) =>
          (status: s.status, alert: s.activeAlert, lean: s.peaks.maxLeanDeg)),
      (previous, next) {
        if (previous == null || next.status != RecordingStatus.active) {
          return;
        }
        final cue = coachCue(
          previousAlert: previous.alert,
          alert: next.alert,
          previousMaxLeanDeg: previous.lean,
          maxLeanDeg: next.lean,
        );
        if (cue == null) return;
        final l10n = context.l10n;
        unawaited(_say(
          switch (cue.cue) {
            CoachCue.overspeed => l10n.coachOverspeed,
            CoachCue.takeABreak => l10n.coachTakeABreak,
            CoachCue.leanMilestone => l10n.coachLeanMilestone(cue.deg!),
          },
          Localizations.localeOf(context).languageCode,
        ));
      },
    );
    return const SizedBox.shrink();
  }
}
