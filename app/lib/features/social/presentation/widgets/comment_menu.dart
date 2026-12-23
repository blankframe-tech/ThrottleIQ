import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../moderation/presentation/widgets/report_bottom_sheet.dart';
import '../../domain/entities/ride_comment_entity.dart';

/// Report another rider's comment, or open their profile (where Block is).
/// Google Play requires both for user content.
class CommentMenu extends ConsumerWidget {
  const CommentMenu({super.key, required this.rideId, required this.comment});

  final String rideId;
  final RideCommentEntity comment;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (comment.userId == ref.watch(currentUserProvider)?.uid) {
      return const SizedBox.shrink();
    }
    return PopupMenuButton<String>(
      onSelected: (value) {
        if (value == 'profile') {
          context.push('/profile/${comment.userId}');
          return;
        }
        ReportBottomSheet.show(
          context,
          reportedId: comment.userId,
          // 'user', not 'comment': the deployed rules only accept
          // post/chat/ride/user. The path tells the reviewer which comment.
          contentType: 'user',
          contentId: 'rides/$rideId/comments/${comment.id}',
        );
      },
      itemBuilder: (_) => [
        PopupMenuItem(value: 'profile', child: Text(context.l10n.viewProfile)),
        PopupMenuItem(value: 'report', child: Text(context.l10n.report)),
      ],
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Icon(Icons.more_horiz,
            size: 16, color: context.palette.textTertiary),
      ),
    );
  }
}
