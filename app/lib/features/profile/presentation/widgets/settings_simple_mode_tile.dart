import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/services/app_modules.dart';
import '../../../../core/theme/app_theme_context.dart';
import 'settings_switch_tile.dart';

/// Settings → Simple mode (ThrottleEZ, #240): one switch on the main page,
/// saved in [appModulesProvider]. The community picker stays in Advanced.
class SettingsSimpleModeTile extends ConsumerWidget {
  const SettingsSimpleModeTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return SettingsSwitchTile(
      key: const Key('simple_mode_switch'),
      icon: Icons.auto_awesome_outlined,
      title: l10n.simpleModeTitle,
      subtitle: l10n.simpleModeSubtitle,
      value: ref.watch(appModulesProvider).simple,
      onChanged: (v) => _setSimple(context, ref, v),
    );
  }

  /// Simple mode (ThrottleEZ) hides whole areas at once, so it skips
  /// the per-module warnings in Advanced: turning it on asks once, turning it off
  /// asks nothing. Then the rider lands on the new home tab.
  Future<void> _setSimple(BuildContext context, WidgetRef ref, bool on) async {
    final l10n = context.l10n;
    final current = ref.read(appModulesProvider);
    if (current.simple == on) return;
    if (on) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogCtx) => AlertDialog(
          backgroundColor: dialogCtx.palette.surface,
          title: Text(dialogCtx.l10n.simpleModeOnTitle,
              style: TextStyle(
                  color: dialogCtx.palette.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          content: Text(dialogCtx.l10n.simpleModeOnBody,
              style: TextStyle(
                  color: dialogCtx.palette.textSecondary,
                  fontSize: 14,
                  height: 1.4)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogCtx).pop(false),
              style: TextButton.styleFrom(
                  foregroundColor: dialogCtx.palette.textSecondary),
              child: Text(dialogCtx.l10n.cancelAction),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogCtx).pop(true),
              child: Text(dialogCtx.l10n.simpleModeOnAction),
            ),
          ],
        ),
      );
      if (confirmed != true || !context.mounted) return;
    }
    final next = current.copyWith(simple: on);
    await ref.read(appModulesProvider.notifier).set(next);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content:
            Text(on ? l10n.modulesUpdatedSnack : l10n.simpleModeOffSnack)));
    context.go(next.home);
  }
}
