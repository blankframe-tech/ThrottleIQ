import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/services/app_modules.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../auth/presentation/screens/onboarding_tour_provider.dart';
import '../../../auth/presentation/widgets/legal_notice.dart';
import 'settings_analytics_tile.dart';
import 'settings_link_tile.dart';

/// Settings → Privacy & Safety: blocked users, usage stats and the demo
/// feature tour (hidden in Simple mode: every step is about a tab it hides).
/// The public live link lives in Advanced.
class SettingsPrivacySection extends ConsumerWidget {
  const SettingsPrivacySection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(context.l10n.privacySafety,
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: context.palette.textPrimary)),
          ],
        ),
        const SizedBox(height: 12),
        SettingsLinkTile(
          icon: Icons.block,
          title: context.l10n.blockedUsers,
          subtitle: context.l10n.manageAccountsHaveBlocked,
          onTap: () => context.push('/blocked-users'),
        ),
        const SizedBox(height: 10),
        const SettingsAnalyticsTile(),
        const SizedBox(height: 10),
        SettingsLinkTile(
          inkKey: const Key('settings_privacy_policy'),
          icon: Icons.privacy_tip_outlined,
          title: context.l10n.privacyPolicy,
          subtitle: context.l10n.privacyPolicySubtitle,
          onTap: openPrivacyPolicy,
        ),
        if (!ref.watch(appModulesProvider).simple) ...[
          const SizedBox(height: 10),
          SettingsLinkTile(
            icon: Icons.play_circle_outline,
            title: context.l10n.seeDemoFeatureTour,
            subtitle: context.l10n.replayInteractiveFeatureGuides,
            onTap: () async {
              await resetOnboardingTour();
              if (context.mounted) {
                context.push('/auth/onboarding?demo=1');
              }
            },
          ),
        ],
      ],
    );
  }
}
