import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/services/app_update_gate.dart';
import '../../core/i18n/l10n_context.dart';

/// Sends a friend the install link through the phone's share sheet. For
/// screens that are empty until friends join.
class InviteFriendsButton extends StatelessWidget {
  const InviteFriendsButton({super.key});

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
        key: const Key('invite_friends'),
        onPressed: () {
          // iPads refuse the share sheet without the button's place.
          final box = context.findRenderObject() as RenderBox;
          Share.share(
            context.l10n.inviteFriendsMessage('$kInstallUrl?c=invite'),
            sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size,
          );
        },
        icon: const Icon(Icons.person_add_alt, size: 18),
        label: Text(context.l10n.rideModeInviteFriendsAction),
      );
}
