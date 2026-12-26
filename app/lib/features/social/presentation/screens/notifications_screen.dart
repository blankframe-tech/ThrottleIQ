import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/error_reporter.dart';
import '../../../../core/utils/firebase_error_mapper.dart';
import '../../../../core/utils/extensions/datetime_extensions.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../shared/widgets/user_avatar.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../domain/entities/app_notification_entity.dart';
import '../../data/repositories/group_ride_repository.dart';
import '../providers/group_ride_providers.dart';
import '../providers/notification_providers.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../core/i18n/l10n_context.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  bool _markedRead = false;

  // Marks everything unread-at-open-time read, once, the first time this
  // screen's data arrives — not on every rebuild (the list itself doesn't
  // change just because read-state changed, but re-running this on every
  // build would just be redundant no-op writes).
  void _markAllReadOnce(List<AppNotificationEntity> notifications) {
    if (_markedRead) return;
    final uid = ref.read(currentUserProvider)?.uid;
    if (uid == null) return;
    final unreadIds =
        notifications.where((n) => !n.read).map((n) => n.id).toList();
    if (unreadIds.isEmpty) return;
    _markedRead = true;
    ref.read(notificationRepositoryProvider).markAllRead(uid, unreadIds);
  }

  @override
  Widget build(BuildContext context) {
    final notificationsAsync = ref.watch(notificationsProvider);

    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppBar(title: Text(context.l10n.notifications)),
      body: notificationsAsync.when(
        loading: () => Center(
            child: CircularProgressIndicator(color: context.palette.primary)),
        error: (e, _) => ErrorView(
          error: e,
          onRetry: () => ref.invalidate(notificationsProvider),
        ),
        data: (notifications) {
          WidgetsBinding.instance
              .addPostFrameCallback((_) => _markAllReadOnce(notifications));

          if (notifications.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.paddingLg),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.notifications_none,
                        size: 64, color: context.palette.textTertiary),
                    const SizedBox(height: 16),
                    Text(context.l10n.noNotificationsYet,
                        style: TextStyle(
                            color: context.palette.textSecondary,
                            fontSize: 16)),
                  ],
                ),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(AppDimensions.paddingMd),
            itemCount: notifications.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) =>
                _NotificationTile(notification: notifications[i]),
          );
        },
      ),
    );
  }
}

class _NotificationTile extends ConsumerStatefulWidget {
  final AppNotificationEntity notification;
  const _NotificationTile({required this.notification});

  @override
  ConsumerState<_NotificationTile> createState() => _NotificationTileState();
}

class _NotificationTileState extends ConsumerState<_NotificationTile> {
  bool _accepting = false;

  AppNotificationEntity get notification => widget.notification;

  String _label() {
    final name = notification.fromName;
    switch (notification.type) {
      case NotificationType.follow:
        return context.l10n.notifFollowedYou(name);
      case NotificationType.groupRideInvite:
        return context.l10n.notifInvitedToRide(name);
      case NotificationType.groupRideJoined:
        return context.l10n.notifJoinedYourRide(name);
    }
  }

  String _relativeTime() => notification.createdAt.timeAgoIn(context.l10n);

  /// Tapping a group-ride invite asks first: anyone can send an invite, and
  /// joining shares the rider's live location with the whole ride. Agreeing
  /// here also counts as the map's location consent, so it isn't asked twice.
  Future<void> _acceptGroupRideInvite() async {
    if (_accepting) return;
    final user = ref.read(currentUserProvider);
    final groupRideId = notification.groupRideId;
    // isActionableGroupRideInvite also checks the id is safe to route to.
    if (user == null ||
        groupRideId == null ||
        !notification.isActionableGroupRideInvite) {
      return;
    }

    final name = notification.fromName.trim().isEmpty
        ? context.l10n.aRider
        : notification.fromName.trim();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.l10n.groupRideInviteConfirmTitle(name)),
        content: Text(dialogContext.l10n.groupRideInviteConfirmBody(name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(dialogContext.l10n.cancelAction),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(dialogContext.l10n.joinRideAction),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;

    setState(() => _accepting = true);
    try {
      await ref.read(groupRideRepositoryProvider).acceptInvitation(
            groupRideId: groupRideId,
            userId: user.uid,
            userName: (user.displayName ?? '').trim().isEmpty
                ? 'Rider'
                : user.displayName!.trim(),
            userPhotoUrl: user.photoURL ?? '',
          );
    } catch (e) {
      if (!mounted) return;
      setState(() => _accepting = false);
      final failure = e is GroupRideJoinException ? e.kind : null;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(
            content: Text(switch (failure) {
          GroupRideJoinFailure.alreadyEnded =>
            context.l10n.joinRideAlreadyEnded,
          GroupRideJoinFailure.removed => context.l10n.joinRideRemoved,
          _ => context.l10n.couldntJoinRide(mapFirestoreError(e, context.l10n)),
        })));
      return;
    }
    if (!mounted) return;
    setState(() => _accepting = false);
    ref
        .read(groupRideLocationConsentProvider.notifier)
        .update((ids) => {...ids, groupRideId});

    // Best-effort: tells the inviter their friend actually showed up, same
    // "written from the joining rider's device" model as joining by code
    // (join_group_ride_by_code_sheet.dart). notifyGroupRideInvite's `fromUid`
    // is always the ride's creator — inviteUsers is creator-only — so the
    // invite notification we're accepting already tells us who to notify back.
    // Not awaited: on a weak signal it takes seconds, and a rider who left
    // this screen meanwhile would miss the map and their recording.
    unawaited(ref
        .read(notificationRepositoryProvider)
        .notifyGroupRideJoined(
          toUid: notification.fromUid,
          fromUid: user.uid,
          fromName: (user.displayName ?? '').trim().isEmpty
              ? 'Rider'
              : user.displayName!.trim(),
          groupRideId: groupRideId,
          fromPhotoUrl: user.photoURL,
        )
        // Creator just won't find out until they open the ride.
        .catchError((Object e, StackTrace st) =>
            reportSilently(e, st, where: 'social.notifyGroupRideJoined')));

    // They are riding too, so their own recording starts. `go`, not `push`:
    // see RideModeSelector on the redirect it avoids.
    context.go('/group-ride/$groupRideId?start=1');
  }

  void _onTap() {
    if (notification.isActionableGroupRideInvite) {
      _acceptGroupRideInvite();
      return;
    }
    if (notification.isViewableGroupRideJoined) {
      context.push('/group-ride/${notification.groupRideId}');
      return;
    }
    context.push('/profile/${notification.fromUid}');
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: notification.read
          ? context.palette.surface
          : context.palette.primary.withValues(alpha: 0.06),
      borderRadius: BorderRadius.circular(context.shape.radiusMd),
      child: InkWell(
        borderRadius: BorderRadius.circular(context.shape.radiusMd),
        onTap: _accepting ? null : _onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(context.shape.radiusMd),
            border: Border.all(color: context.palette.border),
          ),
          child: Row(
            children: [
              UserAvatar(
                  photoUrl: notification.fromPhotoUrl,
                  name: notification.fromName,
                  radius: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_label(),
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: context.palette.textPrimary)),
                    const SizedBox(height: 2),
                    Text(
                        notification.isActionableGroupRideInvite
                            ? context.l10n.tapJoin(_relativeTime())
                            : notification.isViewableGroupRideJoined
                                ? context.l10n.tapView(_relativeTime())
                                : _relativeTime(),
                        style: TextStyle(
                            fontSize: 12, color: context.palette.textTertiary)),
                  ],
                ),
              ),
              if (_accepting)
                SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: context.palette.primary),
                )
              else if (notification.isActionableGroupRideInvite ||
                  notification.isViewableGroupRideJoined)
                Icon(Icons.groups_outlined,
                    size: 20, color: context.palette.primary),
              if (!notification.read)
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                      color: context.palette.primary, shape: BoxShape.circle),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
