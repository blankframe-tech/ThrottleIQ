import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/error_reporter.dart';
import '../../../../core/utils/firebase_error_mapper.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../moderation/presentation/widgets/report_bottom_sheet.dart';
import '../../../profile/presentation/providers/profile_providers.dart';

/// The ⋮ on a piece of rider content (post, reply, place review, place):
/// Delete when the viewer may, Report and Block for someone else's. Renders
/// nothing when there is nothing to offer.
class ContentActionsMenu extends ConsumerWidget {
  final String authorId;

  /// One of the types the `reports` create rule accepts. Only 'post' on a
  /// real post path carries an evidence snapshot; everything else is 'user'.
  final String contentType;

  /// The document path, so a moderator can open it in the console.
  final String contentId;
  final bool canBlock;
  final VoidCallback? onDelete;

  const ContentActionsMenu({
    super.key,
    required this.authorId,
    required this.contentType,
    required this.contentId,
    this.canBlock = true,
    this.onDelete,
  });

  Future<void> _block(BuildContext context, WidgetRef ref, String myUid) async {
    // Captured up front: blocking can remove the very row this menu is on.
    final messenger = ScaffoldMessenger.of(context);
    final container = ProviderScope.containerOf(context);
    final l10n = context.l10n;
    try {
      await ref.read(profileRepositoryProvider).blockUser(myUid, authorId);
    } catch (e, st) {
      reportSilently(e, st, where: 'content menu: block');
      messenger.showSnackBar(SnackBar(
          content: Text(l10n.couldntBlockRider(mapFirestoreError(e, l10n)))));
      return;
    }
    container.invalidate(blockedUsersProvider);
    messenger.showSnackBar(SnackBar(content: Text(l10n.userBlocked)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uid = ref.watch(currentUserProvider)?.uid;
    final others = uid != null && uid != authorId;
    if (!others && onDelete == null) return const SizedBox.shrink();
    final l10n = context.l10n;

    return PopupMenuButton<String>(
      icon:
          Icon(Icons.more_vert, size: 18, color: context.palette.textTertiary),
      padding: EdgeInsets.zero,
      onSelected: (value) {
        switch (value) {
          case 'delete':
            onDelete?.call();
          case 'report':
            ReportBottomSheet.show(
              context,
              // Script-seeded places have no author; the rule needs non-empty.
              reportedId: authorId.isEmpty ? 'unknown' : authorId,
              contentType: contentType,
              contentId: contentId,
            );
          case 'block':
            _block(context, ref, uid!);
        }
      },
      itemBuilder: (_) => [
        if (onDelete != null)
          PopupMenuItem(value: 'delete', child: Text(l10n.delete)),
        if (others)
          PopupMenuItem(
            value: 'report',
            child: Text(contentType == 'post' ? l10n.reportPost : l10n.report),
          ),
        if (others && canBlock && authorId.isNotEmpty)
          PopupMenuItem(value: 'block', child: Text(l10n.blockUser)),
      ],
    );
  }
}

/// "Delete X?" with Cancel / Delete. True only on Delete.
Future<bool> confirmContentDelete(
  BuildContext context, {
  required String title,
  String? body,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: ctx.palette.surface,
      title: Text(title, style: TextStyle(color: ctx.palette.textPrimary)),
      content: body == null
          ? null
          : Text(body, style: TextStyle(color: ctx.palette.textSecondary)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(ctx.l10n.cancelAction,
              style: TextStyle(color: ctx.palette.textSecondary)),
        ),
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(ctx.l10n.delete,
              style: TextStyle(color: ctx.palette.danger)),
        ),
      ],
    ),
  );
  return confirmed == true;
}
