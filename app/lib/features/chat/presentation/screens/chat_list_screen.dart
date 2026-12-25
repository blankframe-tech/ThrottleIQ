import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/utils/firebase_error_mapper.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/user_avatar.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../profile/domain/entities/user_profile_entity.dart';
import '../../../profile/presentation/providers/profile_providers.dart';
import '../../domain/entities/chat_entity.dart';
import '../providers/chat_providers.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/i18n/numeric_locale.dart';

class ChatListScreen extends ConsumerWidget {
  const ChatListScreen({super.key});

  void _showNewChatModal(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.palette.surface,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(context.shape.radiusXl)),
      ),
      builder: (ctx) => const _NewChatSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chatsAsync = ref.watch(userChatsProvider);
    final myUid = ref.watch(currentUserProvider)?.uid;

    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppBar(
        title: Text(context.l10n.messages),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_comment_outlined),
            tooltip: context.l10n.newMessage,
            onPressed: () => _showNewChatModal(context, ref),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showNewChatModal(context, ref),
        icon: Icon(Icons.edit,
            color: AppTheme.primaryButtonForeground(context.palette), size: 20),
        label: Text(context.l10n.newMessageTitle,
            style: TextStyle(
                color: AppTheme.primaryButtonForeground(context.palette),
                fontWeight: FontWeight.w600)),
        backgroundColor: context.palette.primary,
      ),
      body: chatsAsync.when(
        loading: () => Center(
            child: CircularProgressIndicator(color: context.palette.primary)),
        error: (e, _) => ErrorView(
          error: e,
          showBugReport: true,
          onRetry: () => ref.invalidate(userChatsProvider),
        ),
        data: (allChats) {
          final chats = visibleChats(
            allChats,
            myUid: myUid,
            blocked:
                ref.watch(blockedUsersProvider).valueOrNull ?? const <String>{},
          );
          if (chats.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.paddingLg),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.chat_bubble_outline,
                        size: 64, color: context.palette.textTertiary),
                    const SizedBox(height: 16),
                    Text(context.l10n.noMessagesYet,
                        style: TextStyle(
                            color: context.palette.textSecondary,
                            fontSize: 16)),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () => _showNewChatModal(context, ref),
                      icon: const Icon(Icons.send, size: 18),
                      label: Text(context.l10n.startConversation),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: context.palette.primary,
                        foregroundColor:
                            AppTheme.primaryButtonForeground(context.palette),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                context.shape.radiusFull)),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(AppDimensions.paddingMd),
            itemCount: chats.length,
            separatorBuilder: (_, __) => Divider(color: context.palette.border),
            itemBuilder: (context, index) {
              final chat = chats[index];
              final otherUserId = chat.participants
                  .firstWhere((id) => id != myUid, orElse: () => '');
              if (otherUserId.isEmpty) return const SizedBox.shrink();

              // A rider who deleted their account: no profile to look up.
              final deleted = otherUserId == kDeletedChatParticipant;
              final otherProfileAsync =
                  deleted ? null : ref.watch(profileProvider(otherUserId));
              if (otherProfileAsync != null &&
                  otherProfileAsync.isLoading &&
                  !otherProfileAsync.hasValue) {
                return ListTile(title: Text(context.l10n.loading));
              }
              // A profile the rules won't let us read (private / mutual-only
              // visibility) or that no longer exists used to hide the WHOLE
              // conversation (issues §90.A12b). The chat itself is still
              // readable, so show it under a placeholder name instead.
              final profile = otherProfileAsync?.valueOrNull;
              final name = deleted
                  ? context.l10n.deletedRider
                  : profile?.bestName ?? context.l10n.riderFallbackName;

              final lastMsg = chat.lastMessage;
              String subtitle = context.l10n.sayHi;

              if (lastMsg != null) {
                subtitle = lastMsg['text'] ?? '';
                // Only an anonymised message has empty text (rules refuse it).
                if (subtitle.isEmpty) subtitle = context.l10n.messageDeleted;
              }

              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: UserAvatar(
                    photoUrl: profile?.photoUrl, name: name, radius: 24),
                title: Text(name,
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: context.palette.textPrimary)),
                subtitle: Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: context.palette.textSecondary),
                ),
                trailing: Text(
                  DateFormat('d MMM', kNumericLocale).format(chat.updatedAt),
                  style: TextStyle(
                      color: context.palette.textTertiary, fontSize: 12),
                ),
                onTap: () => context.push('/chats/${chat.id}', extra: profile),
              );
            },
          );
        },
      ),
    );
  }
}

class _NewChatSheet extends ConsumerStatefulWidget {
  const _NewChatSheet();

  @override
  ConsumerState<_NewChatSheet> createState() => _NewChatSheetState();
}

class _NewChatSheetState extends ConsumerState<_NewChatSheet> {
  final _searchController = TextEditingController();
  List<UserProfileEntity> _results = [];
  bool _searching = false;
  String? _error;

  /// Why a tapped rider's chat didn't open. Inline: a SnackBar would render
  /// under this sheet.
  String? _startError;

  /// Drops the answer of a search the rider has since typed past.
  int _searchSeq = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _performSearch(String query) async {
    final q = query.trim();
    final seq = ++_searchSeq;
    if (q.isEmpty) {
      if (mounted) {
        setState(() {
          _results = [];
          _searching = false;
          _error = null;
          _startError = null;
        });
      }
      return;
    }

    setState(() {
      _searching = true;
      _error = null;
      _startError = null;
    });

    try {
      final repo = ref.read(profileRepositoryProvider);
      final myUid = ref.read(currentUserProvider)?.uid;
      final looksLikeEmail =
          q.contains('@') && q.contains('.') && !q.startsWith('@');
      final list = looksLikeEmail
          ? await repo.searchByEmail(q)
          : await repo.searchByUsername(q);

      if (mounted && seq == _searchSeq) {
        setState(() {
          _results = list.where((u) => u.uid != myUid).toList();
          _searching = false;
        });
      }
    } catch (e) {
      if (mounted && seq == _searchSeq) {
        setState(() {
          _error = mapFirestoreError(e, context.l10n);
          _searching = false;
        });
      }
    }
  }

  Future<void> _startChat(UserProfileEntity rider) async {
    final myUid = ref.read(currentUserProvider)?.uid;
    if (myUid == null) return;

    setState(() => _startError = null);
    try {
      final chatId = await ref
          .read(chatRepositoryProvider)
          .getOrCreateChat(myUid, rider.uid);
      if (mounted) {
        Navigator.pop(context);
        context.push('/chats/$chatId', extra: rider);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _startError = mapFirestoreError(e, context.l10n));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsetsDirectional.only(
        bottom: bottomInset,
        start: AppDimensions.paddingMd,
        end: AppDimensions.paddingMd,
        top: AppDimensions.paddingMd,
      ),
      child: SizedBox(
        height: 480,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  context.l10n.newMessageTitle,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: context.palette.textPrimary,
                  ),
                ),
                const Spacer(),
                IconButton(
                  tooltip: context.l10n.close,
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                  color: context.palette.textSecondary,
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _searchController,
              autofocus: true,
              style: TextStyle(color: context.palette.textPrimary),
              decoration: InputDecoration(
                hintText: context.l10n.searchRiderByUsername,
                hintStyle: TextStyle(color: context.palette.textTertiary),
                prefixIcon:
                    Icon(Icons.search, color: context.palette.textTertiary),
                filled: true,
                fillColor: context.palette.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(context.shape.radiusMd),
                  borderSide: BorderSide(color: context.palette.border),
                ),
              ),
              onChanged: (val) => _performSearch(val),
            ),
            const SizedBox(height: 12),
            if (_startError != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(_startError!,
                    style:
                        TextStyle(color: context.palette.danger, fontSize: 13)),
              ),
            if (_searching)
              const Center(
                  child: Padding(
                      padding: EdgeInsets.all(24),
                      child: CircularProgressIndicator()))
            else if (_error != null)
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _error!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: context.palette.danger, fontSize: 13),
                    ),
                  ],
                ),
              )
            else if (_results.isEmpty && _searchController.text.isNotEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                      context.l10n.noRidersFoundFor(_searchController.text),
                      style: TextStyle(color: context.palette.textSecondary)),
                ),
              )
            else
              Expanded(
                child: ListView.separated(
                  itemCount: _results.length,
                  separatorBuilder: (_, __) =>
                      Divider(color: context.palette.border, height: 1),
                  itemBuilder: (context, index) {
                    final rider = _results[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: UserAvatar(
                          photoUrl: rider.photoUrl,
                          name: rider.bestName,
                          radius: 20),
                      title: Text(rider.bestName,
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: context.palette.textPrimary)),
                      subtitle: rider.username != null
                          ? Text('@${rider.username}',
                              style: TextStyle(
                                  color: context.palette.textSecondary,
                                  fontSize: 13))
                          : null,
                      trailing: Icon(Icons.arrow_forward_ios,
                          size: 14, color: context.palette.textTertiary),
                      onTap: () => _startChat(rider),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
