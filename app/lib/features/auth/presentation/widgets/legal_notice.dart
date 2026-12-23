import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../moderation/presentation/widgets/report_bottom_sheet.dart'
    show kCommunityRulesUrl;

final Uri kPrivacyPolicyUrl =
    Uri.parse('https://www.blankframe.tech/throttle-iq/privacy/');

Future<void> openPrivacyPolicy() =>
    launchUrl(kPrivacyPolicyUrl, mode: LaunchMode.externalApplication);

/// Under the sign-in and sign-up buttons: Play requires riders to accept the
/// rules before they can post, and the privacy policy to be linked in-app.
class LegalNotice extends StatelessWidget {
  const LegalNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(context.l10n.byContinuingYouAgree,
            textAlign: TextAlign.center,
            style:
                TextStyle(color: context.palette.textSecondary, fontSize: 12)),
        Wrap(
          alignment: WrapAlignment.center,
          children: [
            TextButton(
              onPressed: () => launchUrl(kCommunityRulesUrl,
                  mode: LaunchMode.externalApplication),
              child: Text(context.l10n.communityRules),
            ),
            TextButton(
              onPressed: openPrivacyPolicy,
              child: Text(context.l10n.privacyPolicy),
            ),
          ],
        ),
      ],
    );
  }
}
