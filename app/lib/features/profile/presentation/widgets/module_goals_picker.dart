import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/services/app_modules.dart';
import '../../../../core/services/module_goals.dart';
import '../../../../core/services/module_offers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../ride/presentation/providers/auto_tracking_provider.dart';

/// Saves the picker's choice. Mirrors Settings → Advanced's side effect:
/// turning ride tracking off also turns auto-tracking off.
Future<void> saveModuleGoals(WidgetRef ref, ModuleGoals goals) async {
  final current = ref.read(appModulesProvider);
  final next = goals.applyTo(current);
  if (current.rideTracking && !next.rideTracking) {
    await ref.read(autoTrackingEnabledProvider.notifier).disable();
  }
  await ref.read(appModulesProvider.notifier).set(next);
  await ModuleOffersStore.markGoalsDone(DateTime.now());
}

/// "What do you want from ThrottleIQ?" goal picker.
///
/// Used both inside onboarding (step 2) and on `/goals` for existing riders or
/// riders who skipped onboarding's bike step.
class ModuleGoalsPicker extends ConsumerStatefulWidget {
  const ModuleGoalsPicker({
    super.key,
    required this.onSubmit,
    this.busy = false,
    this.header,
  });

  final ValueChanged<ModuleGoals> onSubmit;
  final bool busy;

  /// Optional widget rendered above the heading (e.g. onboarding progress bar).
  final Widget? header;

  @override
  ConsumerState<ModuleGoalsPicker> createState() => _ModuleGoalsPickerState();
}

class _ModuleGoalsPickerState extends ConsumerState<ModuleGoalsPicker> {
  late ModuleGoals _goals;

  @override
  void initState() {
    super.initState();
    _goals = ModuleGoals.from(ref.read(appModulesProvider));
  }

  Widget _tile({
    required Key key,
    required String title,
    required String description,
    required bool value,
    required ValueChanged<bool?>? onChanged,
    bool alwaysIncluded = false,
  }) {
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: palette.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: value && !alwaysIncluded && onChanged != null
                ? palette.primary.withValues(alpha: 0.45)
                : palette.border,
          ),
        ),
        child: CheckboxListTile(
          key: key,
          value: value,
          onChanged: onChanged,
          activeColor: palette.primary,
          checkColor: AppTheme.primaryButtonForeground(palette),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          controlAffinity: ListTileControlAffinity.trailing,
          title: Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: palette.textPrimary,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    color: palette.textSecondary,
                    height: 1.35,
                  ),
                ),
                if (alwaysIncluded) ...[
                  const SizedBox(height: 4),
                  Text(
                    context.l10n.goalAlwaysIncluded,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: palette.textTertiary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    final busy = widget.busy;

    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.header != null) ...[
            widget.header!,
            const SizedBox(height: 24),
          ],
          Text(
            l10n.goalsTitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: palette.textPrimary,
              letterSpacing: -0.4,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.goalsSubtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: palette.textSecondary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 24),
          _tile(
            key: const Key('goal_tracking'),
            title: l10n.goalTracking,
            description: l10n.goalTrackingDesc,
            value: _goals.tracking,
            onChanged: busy
                ? null
                : (v) => setState(
                      () => _goals = _goals.copyWith(tracking: v ?? false),
                    ),
          ),
          _tile(
            key: const Key('goal_maintenance'),
            title: l10n.goalMaintenance,
            description: l10n.goalMaintenanceDesc,
            value: true,
            onChanged: null,
            alwaysIncluded: true,
          ),
          _tile(
            key: const Key('goal_family'),
            title: l10n.goalFamily,
            description: l10n.goalFamilyDesc,
            // Follows tracking: there is nothing to share without rides.
            value: _goals.tracking,
            onChanged: null,
          ),
          _tile(
            key: const Key('goal_connect'),
            title: l10n.goalConnect,
            description: l10n.goalConnectDesc,
            value: _goals.connect,
            onChanged: busy
                ? null
                : (v) => setState(
                      () => _goals = _goals.copyWith(connect: v ?? false),
                    ),
          ),
          _tile(
            key: const Key('goal_help'),
            title: l10n.goalHelp,
            description: l10n.goalHelpDesc,
            value: _goals.connect || _goals.help,
            onChanged: busy || _goals.connect
                ? null
                : (v) => setState(
                      () => _goals = _goals.copyWith(help: v ?? false),
                    ),
          ),
          _tile(
            key: const Key('goal_local'),
            title: l10n.goalLocal,
            description: l10n.goalLocalDesc,
            value: _goals.local,
            onChanged: busy
                ? null
                : (v) => setState(
                      () => _goals = _goals.copyWith(local: v ?? false),
                    ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.goalsFootnote,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: palette.textTertiary,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            key: const Key('goals_submit'),
            onPressed: busy ? null : () => widget.onSubmit(_goals),
            child: busy
                ? SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: palette.primary,
                    ),
                  )
                : Text(
                    _goals.noneTicked
                        ? l10n.goalsContinueMaintenanceOnly
                        : l10n.goalsContinue,
                    textAlign: TextAlign.center,
                  ),
          ),
        ],
      ),
    );
  }
}
