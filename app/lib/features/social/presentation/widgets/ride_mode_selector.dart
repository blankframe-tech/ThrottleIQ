import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/services/app_modules.dart';

import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/firebase_error_mapper.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/repositories/group_ride_repository.dart';
import '../providers/group_ride_providers.dart';
import '../providers/notification_providers.dart';
import 'group_ride_friend_picker.dart';
import 'join_group_ride_by_code_sheet.dart';
import '../../../../core/i18n/l10n_context.dart';

/// Explicit Solo/Group choice on the Record screen, sitting where the plain
/// "Ride with friends" button used to — an up-front choice is more
/// discoverable than a single button that only ever meant "group."
///
/// Deliberately an inline segmented control rather than a separate screen:
/// the Record screen's whole design (see its own doc comments) already
/// treats adding screens between the rider and the throttle as a cost to
/// justify, not a default. Solo is the default and does nothing on its own —
/// slide/hold-to-start already *is* the solo flow — so picking it here is
/// purely making an implicit choice explicit. Picking Group reveals the two
/// real group actions: inviting friends (existing flow) or joining one by
/// code (new — see `group_ride_join_code.dart`).
class RideModeSelector extends ConsumerStatefulWidget {
  const RideModeSelector({super.key});

  @override
  ConsumerState<RideModeSelector> createState() => _RideModeSelectorState();
}

enum _RideMode { solo, group }

class _RideModeSelectorState extends ConsumerState<RideModeSelector> {
  _RideMode _mode = _RideMode.solo;
  bool _busy = false;

  Future<void> _inviteFriends() async {
    if (_busy) return;

    final user = ref.read(currentUserProvider);
    if (user == null) return;

    final picked = await GroupRideFriendPickerSheet.show(context);
    if (!mounted || picked == null || picked.isEmpty) return;

    setState(() => _busy = true);

    final inviterName = (user.displayName ?? '').trim().isEmpty
        ? context.l10n.aRider
        : user.displayName!.trim();

    final invitees = [
      for (final rider in picked)
        GroupRideInvitee(
          userId: rider.uid,
          userName: rider.bestName,
          userPhotoUrl: rider.photoUrl ?? '',
        ),
    ];

    try {
      final repo = ref.read(groupRideRepositoryProvider);
      final groupRideId = await repo.createGroupRide(
        creatorId: user.uid,
        creatorName: inviterName,
        creatorPhotoUrl: user.photoURL ?? '',
        name: context.l10n.inviterGroupRide(inviterName),
        startTime: DateTime.now(),
        // The ride is live the moment it's created — this isn't a scheduled
        // "planned" meet-up, the creator's recording starts immediately.
        status: 'active',
      );

      await repo.inviteUsers(groupRideId: groupRideId, invitees: invitees);

      // In-app notifications only — see NotificationRepository
      // .notifyGroupRideInvite; a real phone push needs a Cloud Function that
      // this project doesn't deploy yet. One failed write must not sink the
      // whole ride, so these are individually best-effort. In parallel: each
      // may wait out its ack timeout (§104.6).
      final notifications = ref.read(notificationRepositoryProvider);
      await Future.wait([
        for (final rider in picked)
          notifications
              .notifyGroupRideInvite(
                toUid: rider.uid,
                fromUid: user.uid,
                fromName: inviterName,
                fromPhotoUrl: user.photoURL,
                groupRideId: groupRideId,
              )
              // The invitation doc still exists; they can be re-pinged.
              .catchError((Object e) => debugPrint('Invite ping failed: $e')),
      ]);

      if (!mounted) return;
      // `go`, not `push`, and the recording is kicked off by the destination
      // screen rather than here. RecordScreen's build schedules a
      // post-frame `context.go('/ride/active')` the instant recording turns
      // active — starting the ride while RecordScreen is still mounted would
      // race that redirect and dump the rider on the solo ride screen instead
      // of the group map. Replacing the route first tears RecordScreen down,
      // so by the time recording starts there is nothing left to redirect.
      context.go('/group-ride/$groupRideId?start=1');
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
              content: Text(context.l10n
                  .couldntStartGroupRide(mapFirestoreError(e, context.l10n)))),
        );
    }
  }

  Future<void> _joinByCode() async {
    if (_busy) return;
    final groupRideId = await JoinGroupRideByCodeSheet.show(context);
    if (!mounted || groupRideId == null) return;
    // Joining starts this rider's own recording, so `go` as when creating.
    context.go('/group-ride/$groupRideId?start=1');
  }

  @override
  Widget build(BuildContext context) {
    // Group rides are social; a solo-only rider has nothing to choose.
    if (!ref.watch(appModulesProvider).social) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final liveGroupRide = ref.watch(currentLiveGroupRideProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // A rider already on a live group ride (joined by code or invite, or
        // back here after leaving the map) gets a direct way back to the
        // group map and push-to-talk, rather than having to find the Social
        // tab's Riding Now card.
        if (liveGroupRide != null) ...[
          _LiveGroupRideBanner(
            title: l10n.groupRideLiveBannerTitle,
            rideName: liveGroupRide.name,
            actionLabel: l10n.groupRideLiveBannerAction,
            onOpen: () => context.push('/group-ride/${liveGroupRide.id}'),
          ),
          const SizedBox(height: 10),
        ],
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            boxShadow: context.panelShadow,
            color: context.palette.surface,
            borderRadius: BorderRadius.circular(context.shape.radiusMd),
            border: Border.all(color: context.palette.border),
          ),
          child: Row(
            children: [
              Expanded(
                child: _ModeSegment(
                  label: l10n.rideModeSoloLabel,
                  icon: Icons.person_outline,
                  selected: _mode == _RideMode.solo,
                  onTap: () => setState(() => _mode = _RideMode.solo),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: _ModeSegment(
                  label: l10n.rideModeGroupLabel,
                  icon: Icons.groups_outlined,
                  selected: _mode == _RideMode.group,
                  onTap: () => setState(() => _mode = _RideMode.group),
                ),
              ),
            ],
          ),
        ),
        if (_mode == _RideMode.group) ...[
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _busy ? null : _inviteFriends,
                  icon: _busy
                      ? SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: context.palette.primary),
                        )
                      : const Icon(Icons.person_add_outlined, size: 18),
                  label: Text(l10n.rideModeInviteFriendsAction,
                      overflow: TextOverflow.ellipsis),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 46),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _busy ? null : _joinByCode,
                  icon: const Icon(Icons.pin_outlined, size: 18),
                  label: Text(l10n.rideModeJoinByCodeAction,
                      overflow: TextOverflow.ellipsis),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 46),
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _ModeSegment extends StatelessWidget {
  const _ModeSegment({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
        button: true,
        selected: selected,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(context.shape.radiusSm),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              color: selected ? context.palette.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(context.shape.radiusSm),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon,
                    size: 18,
                    color: selected
                        ? context.palette.surface
                        : context.palette.textPrimary),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: selected
                          ? context.palette.surface
                          : context.palette.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}

class _LiveGroupRideBanner extends StatelessWidget {
  const _LiveGroupRideBanner({
    required this.title,
    required this.rideName,
    required this.actionLabel,
    required this.onOpen,
  });

  final String title;
  final String rideName;
  final String actionLabel;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final primary = context.palette.primary;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
      decoration: BoxDecoration(
        color: primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(context.shape.radiusMd),
        border: Border.all(color: primary),
      ),
      child: Row(
        children: [
          Icon(Icons.groups, color: primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: context.palette.textPrimary,
                  ),
                ),
                Text(
                  rideName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: context.palette.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: FilledButton.icon(
              onPressed: onOpen,
              icon: const Icon(Icons.mic, size: 18),
              label: Text(actionLabel, overflow: TextOverflow.ellipsis),
              style: FilledButton.styleFrom(
                backgroundColor: primary,
                foregroundColor: context.palette.surface,
                minimumSize: const Size(0, 40),
                padding: const EdgeInsets.symmetric(horizontal: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
