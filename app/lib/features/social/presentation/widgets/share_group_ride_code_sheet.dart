import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/services/app_update_gate.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../l10n/app_localizations.dart';

/// Modal sheet showing a group ride's join code back to a rider who already
/// has it — the missing "share" half of the code door in
/// `group_ride_join_code.dart`. The code has existed on every ride since
/// creation, but nothing ever displayed it: this is that screen, reached from
/// [GroupRideMapScreen]'s AppBar while the ride is active.
class ShareGroupRideCodeSheet extends StatefulWidget {
  final String code;
  final String rideName;

  const ShareGroupRideCodeSheet({
    super.key,
    required this.code,
    required this.rideName,
  });

  static Future<void> show(
    BuildContext context, {
    required String code,
    required String rideName,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.palette.background,
      builder: (_) => ShareGroupRideCodeSheet(code: code, rideName: rideName),
    );
  }

  @override
  State<ShareGroupRideCodeSheet> createState() =>
      _ShareGroupRideCodeSheetState();
}

class _ShareGroupRideCodeSheetState extends State<ShareGroupRideCodeSheet> {
  /// Said inside the sheet: a snackbar would be hidden underneath it.
  bool _copied = false;

  void _copy() {
    Clipboard.setData(ClipboardData(text: widget.code));
    setState(() => _copied = true);
  }

  void _share(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // The install link, for friends who don't have the app yet.
    Share.share('${l10n.shareRideCodeMessage(widget.rideName, widget.code)}\n'
        '$kInstallUrl?c=ride_code');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: AppDimensions.paddingMd,
        end: AppDimensions.paddingMd,
        top: AppDimensions.paddingMd,
        bottom:
            MediaQuery.of(context).viewInsets.bottom + AppDimensions.paddingMd,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.shareRideCodeTitle,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: context.palette.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.shareRideCodeSubtitle,
            style:
                TextStyle(fontSize: 12, color: context.palette.textSecondary),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 18),
            decoration: BoxDecoration(
              boxShadow: context.panelShadow,
              color: context.palette.surface,
              borderRadius: BorderRadius.circular(context.shape.radiusMd),
              border: Border.all(color: context.palette.border),
            ),
            alignment: Alignment.center,
            child: Text(
              widget.code,
              style: TextStyle(
                color: context.palette.textPrimary,
                fontSize: 28,
                fontWeight: FontWeight.w700,
                letterSpacing: 6,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _copy,
                  icon: Icon(_copied ? Icons.check : Icons.copy_outlined,
                      size: 18),
                  label: Text(l10n.shareRideCodeCopyAction,
                      overflow: TextOverflow.ellipsis),
                  style:
                      OutlinedButton.styleFrom(minimumSize: const Size(0, 48)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => _share(context),
                  icon: const Icon(Icons.ios_share, size: 18),
                  label: Text(l10n.shareRideCodeShareAction,
                      overflow: TextOverflow.ellipsis),
                  style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
                ),
              ),
            ],
          ),
          if (_copied) ...[
            const SizedBox(height: 8),
            Text(
              l10n.shareRideCodeCopied,
              textAlign: TextAlign.center,
              style:
                  TextStyle(fontSize: 12, color: context.palette.textSecondary),
            ),
          ],
        ],
      ),
    );
  }
}
