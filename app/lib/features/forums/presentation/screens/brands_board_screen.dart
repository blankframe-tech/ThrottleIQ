import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/firebase_error_mapper.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../profile/presentation/providers/profile_providers.dart';
import '../providers/forum_providers.dart';
import 'forums_feed_view.dart';

/// The "Brands" topic board: recent posts from the brand paddock forums
/// (brand and model forums, [brandsBoardSourcesProvider]), each tagged with
/// its brand in the brand's colour. Replaces the separate Brand paddocks
/// section (2026-12-19).
class BrandsBoardScreen extends ConsumerWidget {
  const BrandsBoardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final firstAsync = ref.watch(brandsBoardFirstPageProvider);
    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppBar(title: Text(context.l10n.boardBrands)),
      body: firstAsync.when(
        loading: () => Center(
          child: CircularProgressIndicator(color: context.palette.primary),
        ),
        error: (e, _) => ErrorView(
          error: e,
          onRetry: () => ref.invalidate(brandsBoardSourcesProvider),
        ),
        data: (_) => _list(context, ref),
      ),
    );
  }

  Widget _list(BuildContext context, WidgetRef ref) {
    final blocked =
        ref.watch(blockedUsersProvider).valueOrNull ?? const <String>{};
    final posts = ref
        .watch(brandsBoardNotifierProvider)
        .where((p) => !blocked.contains(p.userId))
        .toList();
    final notifier = ref.read(brandsBoardNotifierProvider.notifier);
    return RefreshIndicator(
      color: context.palette.primary,
      onRefresh: () async {
        ref.invalidate(brandsBoardSourcesProvider);
        await ref.read(brandsBoardFirstPageProvider.future);
      },
      child: ListView(
        padding: const EdgeInsets.all(AppDimensions.paddingMd),
        children: [
          if (posts.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 48),
              child: Text(
                context.l10n.forumsFeedEmpty,
                textAlign: TextAlign.center,
                style: TextStyle(color: context.palette.textSecondary),
              ),
            ),
          for (final p in posts)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ForumFeedPostCard(
                post: p,
                list: brandsBoardNotifierProvider,
              ),
            ),
          if (notifier.hasMore)
            Center(
              child: notifier.isLoadingMore
                  ? CircularProgressIndicator(color: context.palette.primary)
                  : OutlinedButton(
                      onPressed: () async {
                        try {
                          await notifier.loadMore();
                        } catch (e) {
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(mapFirestoreError(e, context.l10n)),
                            ),
                          );
                        }
                      },
                      child: Text(context.l10n.loadMore),
                    ),
            ),
        ],
      ),
    );
  }
}
