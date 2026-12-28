import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../ride/domain/calculators/voice_coach_cue.dart';
import '../../../ride/presentation/providers/cockpit_extras_provider.dart';

/// Settings → Advanced: the voice coach and which warnings it speaks.
class SettingsVoiceCoachTile extends ConsumerWidget {
  const SettingsVoiceCoachTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final on = ref.watch(voiceCoachProvider);
    final cues = ref.watch(voiceCoachCuesProvider);
    final labels = {
      CoachCue.overspeed: l10n.voiceCoachOverspeed,
      CoachCue.leanMilestone: l10n.voiceCoachLean,
      CoachCue.takeABreak: l10n.voiceCoachFatigue,
    };

    return Container(
      decoration: BoxDecoration(
        boxShadow: context.panelShadow,
        color: context.palette.surface,
        borderRadius: BorderRadius.circular(context.shape.radiusMd),
        border: Border.all(color: context.palette.border),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          children: [
            SwitchListTile(
              secondary: Icon(Icons.record_voice_over_outlined,
                  color: context.palette.primary),
              title: Text(l10n.voiceCoachAction,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 14)),
              subtitle: Text(l10n.voiceCoachSubtitle,
                  style: TextStyle(
                      fontSize: 12, color: context.palette.textSecondary)),
              value: on,
              onChanged: ref.read(voiceCoachProvider.notifier).setEnabled,
            ),
            if (on)
              for (final MapEntry(key: cue, value: label) in labels.entries)
                CheckboxListTile(
                  dense: true,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(label),
                  value: cues.contains(cue),
                  onChanged: (v) => ref
                      .read(voiceCoachCuesProvider.notifier)
                      .set(cue, v ?? false),
                ),
          ],
        ),
      ),
    );
  }
}
