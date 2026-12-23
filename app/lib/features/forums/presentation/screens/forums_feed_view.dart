import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/extensions/datetime_extensions.dart';
import '../../../../core/utils/firebase_error_mapper.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/pending_upload_label.dart';
import '../../../../shared/widgets/user_avatar.dart';
import '../../../profile/presentation/providers/profile_providers.dart';
import '../../data/repositories/forum_repository.dart';
import '../../domain/entities/forum_post_entity.dart';
import '../../domain/forum_directory.dart';
import '../providers/forum_bookmarks_provider.dart';
import '../providers/forum_providers.dart';
import '../widgets/forum_post_badges.dart';
import '../widgets/forum_post_images.dart';
import '../widgets/forum_topic_style.dart';

/// A post list a [ForumFeedPostCard] votes through.
typedef ForumPostList = AutoDisposeStateNotifierProvider<ForumPostsNotifier,
    List<ForumPostEntity>>;

/// Posts shown before the suggestions ("scroll a bit, then suggestions").
const int kFeedPostsBeforeSuggestions = 3;

/// The Forums page body: every rider's recent posts, newest first (the All
/// Riders `collectionGroup('posts')` read, so posts in hidden boards stay
/// reachable), with compact suggestions after the first few.
class ForumsFeedView extends ConsumerStatefulWidget {
  const ForumsFeedView({super.key});

  @override
  ConsumerState<ForumsFeedView> createState() => _ForumsFeedViewState();
}

class _ForumsFeedViewState extends ConsumerState<ForumsFeedView>
    with AutomaticKeepAliveClientMixin {
  // Kept alive inside the Social TabBarView, so flipping tabs costs no re-read.
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final firstAsync = ref.watch(forumPostsProvider(kAllRidersForumId));
    return firstAsync.when(
      loading: () => Center(
        child: CircularProgressIndicator(color: context.palette.primary),
      ),
      error: (e, _) => ErrorView(
        error: e,
        onRetry: () => ref.invalidate(forumPostsProvider(kAllRidersForumId)),
      ),
      data: (_) => _buildFeed(),
    );
  }

  Widget _buildFeed() {
    final feed = forumPostsNotifierProvider(kAllRidersForumId);
    final blocked =
        ref.watch(blockedUsersProvider).valueOrNull ?? const <String>{};
    final posts =
        ref.watch(feed).where((p) => !blocked.contains(p.userId)).toList();
    final notifier = ref.read(feed.notifier);
    final split = posts.length < kFeedPostsBeforeSuggestions
        ? posts.length
        : kFeedPostsBeforeSuggestions;

    Widget card(ForumPostEntity p) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: ForumFeedPostCard(post: p, list: feed),
        );

    return RefreshIndicator(
      color: context.palette.primary,
      onRefresh: () async {
        ref.invalidate(forumPostsProvider(kAllRidersForumId));
        await ref.read(forumPostsProvider(kAllRidersForumId).future);
      },
      child: ListView(
        key: const Key('forums_feed'),
        // Bottom room so the Post button never covers the last card.
        padding: const EdgeInsets.fromLTRB(
          AppDimensions.paddingMd,
          AppDimensions.paddingMd,
          AppDimensions.paddingMd,
          88,
        ),
        children: [
          if (posts.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Text(
                context.l10n.forumsFeedEmpty,
                textAlign: TextAlign.center,
                style: TextStyle(color: context.palette.textSecondary),
              ),
            ),
          for (final p in posts.take(split)) card(p),
          const ForumsSuggestions(),
          const SizedBox(height: 12),
          for (final p in posts.skip(split)) card(p),
          if (notifier.hasMore)
            Center(
              child: notifier.isLoadingMore
                  ? Padding(
                      padding: const EdgeInsets.all(8),
                      child: CircularProgressIndicator(
                        color: context.palette.primary,
                      ),
                    )
                  : OutlinedButton(
                      onPressed: () async {
                        try {
                          await notifier.loadMore();
                        } catch (e) {
                          if (!mounted) return;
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

/// The compact block under the first posts: the rider's garage forums, the
/// topic boards (Brands first) and saved posts, all as chips.
class ForumsSuggestions extends ConsumerStatefulWidget {
  const ForumsSuggestions({super.key});

  @override
  ConsumerState<ForumsSuggestions> createState() => _ForumsSuggestionsState();
}

class _ForumsSuggestionsState extends ConsumerState<ForumsSuggestions> {
  // The board being created/opened (getOrCreateGeneralForum can take a few
  // seconds on first open), so its chip shows a spinner (issues §54).
  String? _resolving;

  Future<void> _openBoard(TopicBoard board) async {
    if (_resolving != null) return;
    setState(() => _resolving = board.slug);
    try {
      final forum = await ForumRepository().getOrCreateGeneralForum(
        topic: board.topic,
      );
      if (!mounted) return;
      context.push('/forums/${forum.id}');
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(context.l10n
                .couldNotOpenForum(mapFirestoreError(e, context.l10n)))),
      );
    } finally {
      if (mounted) setState(() => _resolving = null);
    }
  }

  Widget _title(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: context.palette.textSecondary,
          ),
        ),
      );

  Widget _chip(String key, String label, Widget avatar, VoidCallback onTap) =>
      ActionChip(
        key: Key(key),
        avatar: avatar,
        label: Text(label, style: const TextStyle(fontSize: 12)),
        visualDensity: VisualDensity.compact,
        onPressed: onTap,
      );

  @override
  Widget build(BuildContext context) {
    final garage = ref.watch(forumsForGarageProvider).valueOrNull ?? const [];
    final l10n = context.l10n;
    return Column(
      key: const Key('forums_suggestions'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (garage.isNotEmpty) ...[
          _title(l10n.yourGarageHubs),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: garage.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) => _chip(
                'garage_hub_${garage[i].id}',
                garage[i].displayName,
                Icon(
                  Icons.two_wheeler,
                  size: 16,
                  color: context.palette.primary,
                ),
                () => context.push('/forums/${garage[i].id}'),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
        _title(l10n.topicBoards),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            _chip(
              'topic_brands',
              l10n.boardBrands,
              Icon(
                Icons.local_offer_outlined,
                size: 16,
                color: context.palette.primary,
              ),
              () => context.push('/forums/brands'),
            ),
            for (final board in kShownTopicBoards)
              _chip(
                'topic_${board.slug}',
                topicBoardTitle(l10n, board),
                _resolving == board.slug
                    ? SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Color(board.accent),
                        ),
                      )
                    : Icon(
                        topicBoardIcon(board),
                        size: 16,
                        color: Color(board.accent),
                      ),
                () => _openBoard(board),
              ),
            _chip(
              'forums_saved',
              l10n.pulseFilterSaved,
              Icon(
                Icons.bookmark_border,
                size: 16,
                color: context.palette.primary,
              ),
              () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                backgroundColor: context.palette.background,
                builder: (_) => const FractionallySizedBox(
                  heightFactor: 0.8,
                  child: SavedForumPostsList(),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Saved posts — local snapshots, so this list costs no reads.
class SavedForumPostsList extends ConsumerWidget {
  const SavedForumPostsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saved = ref.watch(forumBookmarksProvider);
    if (saved.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingLg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.bookmark_border,
                  size: 48, color: context.palette.textTertiary),
              const SizedBox(height: 12),
              Text(
                context.l10n.pulseNoSaved,
                textAlign: TextAlign.center,
                style: TextStyle(color: context.palette.textSecondary),
              ),
            ],
          ),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(AppDimensions.paddingMd, 4,
          AppDimensions.paddingMd, AppDimensions.paddingLg),
      itemCount: saved.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (_, i) {
        final b = saved[i];
        return AppCard(
          onTap: () => context.push('/forums/${b.forumId}/post/${b.postId}'),
          child: Row(
            children: [
              Icon(forumPostTypeIcon(b.postType),
                  color: context.palette.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(b.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: context.palette.textPrimary)),
                    if (b.forumName.isNotEmpty)
                      Text(b.forumName,
                          style: TextStyle(
                              fontSize: 12,
                              color: context.palette.textSecondary)),
                  ],
                ),
              ),
              IconButton(
                tooltip: context.l10n.unsavePost,
                icon: Icon(Icons.bookmark, color: context.palette.primary),
                onPressed: () =>
                    ref.read(forumBookmarksProvider.notifier).removeKey(b.key),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// One discussion in a feed: origin forum (a brand's forums tagged in that
/// brand's colour), post tag, title + snippet, author with their bike,
/// score, replies, age, and a bookmark. Votes go through [list].
class ForumFeedPostCard extends ConsumerWidget {
  final ForumPostEntity post;
  final ForumPostList list;
  const ForumFeedPostCard({super.key, required this.post, required this.list});

  Future<void> _vote(BuildContext context, WidgetRef ref, int value) async {
    try {
      await ref.read(list.notifier).vote(post.id, value);
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.couldntRecordVoteCheck)),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Session-cached per forum, the same read the All Riders thread makes.
    final forum = post.forumId == kAllRidersForumId
        ? null
        : ref.watch(forumByIdProvider(post.forumId)).valueOrNull;
    final originName = forum?.displayName ?? '';
    final brand = forum == null ? null : brandPaddockFor(forum.brand);
    final saved = ref.watch(forumBookmarksProvider.select((list) =>
        list.any((b) => b.forumId == post.forumId && b.postId == post.id)));

    return AppCard(
      key: Key('feed_post_${post.id}'),
      onTap: () => context.push('/forums/${post.forumId}/post/${post.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (originName.isNotEmpty)
                Flexible(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => context.push('/forums/${post.forumId}'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: brand == null
                            ? context.palette.surfaceVariant
                            : Color(brand.accent).withValues(alpha: 0.16),
                        borderRadius:
                            BorderRadius.circular(context.shape.radiusSm),
                      ),
                      child: Text(
                        originName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: brand == null
                                ? context.palette.textSecondary
                                : Color(brand.accent)),
                      ),
                    ),
                  ),
                ),
              const SizedBox(width: 6),
              ForumPostTypeTag(post: post),
              const Spacer(),
              Text(
                  displayTime(post.createdAt, post.writtenAt)
                      .timeAgoIn(context.l10n),
                  style: TextStyle(
                      fontSize: 11, color: context.palette.textTertiary)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            post.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: context.palette.textPrimary),
          ),
          const SizedBox(height: 4),
          Text(
            post.body,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style:
                TextStyle(fontSize: 13, color: context.palette.textSecondary),
          ),
          if (post.hasPendingWrites) ...[
            const SizedBox(height: 6),
            const PendingUploadLabel(),
          ],
          if (post.imageUrls.isNotEmpty) ...[
            const SizedBox(height: 8),
            ForumPostImages(urls: post.imageUrls, compact: true),
          ],
          if (post.attachment != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  post.attachment!.kind == ForumAttachmentKind.ride
                      ? Icons.route
                      : Icons.build_outlined,
                  size: 14,
                  color: context.palette.textTertiary,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    post.attachment!.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 12, color: context.palette.textTertiary),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              UserAvatar(
                  photoUrl: post.userPhotoUrl, name: post.userName, radius: 11),
              const SizedBox(width: 6),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(post.userName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 12, color: context.palette.textPrimary)),
                    if (post.authorBike != null)
                      AuthorBikeBadge(bike: post.authorBike!),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              IconButton(
                tooltip: context.l10n.upvote,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
                onPressed: () => _vote(context, ref, 1),
                icon: Icon(Icons.arrow_upward,
                    size: 17,
                    color: post.myVote == 1
                        ? context.palette.primary
                        : context.palette.textSecondary),
              ),
              Text('${post.netScore}',
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: context.palette.textPrimary)),
              IconButton(
                tooltip: context.l10n.downvote,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
                onPressed: () => _vote(context, ref, -1),
                icon: Icon(Icons.arrow_downward,
                    size: 17,
                    color: post.myVote == -1
                        ? context.palette.danger
                        : context.palette.textSecondary),
              ),
              const SizedBox(width: 4),
              Icon(Icons.chat_bubble_outline,
                  size: 15, color: context.palette.textSecondary),
              const SizedBox(width: 3),
              Text('${post.replyCount}',
                  style: TextStyle(
                      fontSize: 12, color: context.palette.textSecondary)),
              IconButton(
                tooltip:
                    saved ? context.l10n.unsavePost : context.l10n.savePost,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
                onPressed: () => ref
                    .read(forumBookmarksProvider.notifier)
                    .toggle(post, forumName: originName),
                icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border,
                    size: 19,
                    color: saved
                        ? context.palette.primary
                        : context.palette.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
