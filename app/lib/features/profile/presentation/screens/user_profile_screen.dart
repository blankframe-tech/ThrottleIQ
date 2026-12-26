import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/services/app_modules.dart';

import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/i18n/numeric_locale.dart';
import '../../../../core/utils/firebase_error_mapper.dart';
import '../../../../core/utils/formatters/speed_formatter.dart';
import '../../../../shared/widgets/bug_report_sheet.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/user_avatar.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../auth/presentation/screens/onboarding_tour_provider.dart';
import '../../../auth/presentation/widgets/tour_floating_banner.dart';
import '../../../garage/domain/entities/bike_entity.dart';
import '../../../garage/presentation/providers/garage_provider.dart';
import '../../../social/presentation/providers/follow_providers.dart';
import '../../../social/presentation/providers/ride_feed_provider.dart';
import '../../../social/presentation/widgets/follow_button.dart';
import '../../../social/domain/entities/shared_ride_entity.dart';
import '../../../social/domain/profile_rides.dart';
import '../../../social/presentation/widgets/shared_ride_feed_card.dart';
import '../../../stats/domain/ride_sort.dart';
import '../../../stats/presentation/screens/all_rides_screen.dart';
import '../../../stats/presentation/providers/rider_stats_provider.dart';
import '../../../stats/presentation/widgets/badge_grid.dart';
import '../../../../core/utils/badges.dart';
import '../../../../core/utils/error_reporter.dart';
import '../../../../shared/widgets/editorial.dart';
import '../../domain/bike_visibility.dart';
import '../../domain/entities/user_profile_entity.dart';
import '../providers/profile_providers.dart';
import '../widgets/profile_load_error_view.dart';
import '../../../chat/presentation/providers/chat_providers.dart';

/// A rider's profile: avatar, bio, follow button, total km/rides and
/// (permission allowing) their garage and badges: your own profile shows the
/// full badge grid with progress (it moved off the Rides tab, #287), other
/// riders' show only what they earned. Shared rides open behind a button so
/// the page stays short and they aren't fetched until asked. Reached by
/// tapping the avatar beside "Your journey" on the Rides tab, or a
/// rider's name/avatar in "Find riders" search results or on a forum post —
/// and, with [uid] omitted, it's the signed-in rider's OWN profile view,
/// reached from the garage header menu ('/profile').
///
/// Viewing your own profile is deliberately the same screen rather than a
/// parallel "my profile" one — it's the same information, and a second screen
/// would drift. The only differences are the app-bar **Edit** action (which
/// opens [EditProfileScreen] at '/profile/edit') and the garage section
/// sourcing from the local DB instead of the synced cloud mirror.
///
/// Respects [UserProfileEntity.visibility] via firestore.rules (not just a
/// UI check) — a mutual/private profile a viewer isn't permitted to read
/// surfaces as a Firestore permission-denied error on the doc stream, which
/// this screen renders as an explicit "This profile is private" state
/// rather than a raw error. The garage section is gated separately by
/// [canSeeBikes] / [UserProfileEntity.bikesVisibility].
import '../../../moderation/presentation/widgets/report_bottom_sheet.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../maintenance/presentation/providers/maintenance_provider.dart'
    show maintenanceImperialProvider;

class UserProfileScreen extends ConsumerWidget {
  /// The rider to show. Null → the signed-in rider's own profile.
  final String? uid;
  const UserProfileScreen({super.key, this.uid});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final myUid = ref.watch(currentUserProvider)?.uid;
    final targetUid = uid ?? myUid;
    final isMe = targetUid != null && myUid == targetUid;

    if (targetUid == null) {
      return Scaffold(
        backgroundColor: context.palette.background,
        appBar: AppBar(title: Text(context.l10n.navProfileLabel)),
        body: Center(
          child: Text(context.l10n.signViewProfile,
              style: TextStyle(color: context.palette.textSecondary)),
        ),
      );
    }

    final profileAsync = ref.watch(profileProvider(targetUid));

    return Scaffold(
      backgroundColor: context.palette.background,
      // Only for the tour step that opened this page. Reached from another
      // step's screen, "Back to tour" would pop to that screen, not the tour.
      bottomNavigationBar:
          isMe && ref.watch(activeTourGuideProvider)?.featureKey == 'profile'
              ? const TourFloatingBanner()
              : null,
      appBar: AppBar(
        title: Text(context.l10n.navProfileLabel),
        actions: [
          if (isMe)
            TextButton.icon(
              onPressed: () => context.push('/profile/edit'),
              icon: Icon(Icons.edit_outlined,
                  size: 18, color: context.palette.primary),
              label: Text(context.l10n.edit,
                  style: TextStyle(color: context.palette.primary)),
            )
          else
            PopupMenuButton<String>(
              icon: Icon(Icons.more_vert, color: context.palette.textPrimary),
              onSelected: (value) async {
                if (value == 'block' && myUid != null) {
                  // blockUser also drops the follow edges both ways, so a
                  // blocked rider stops seeing followers/mutual posts
                  // (issues §90.A11). It used to be unguarded: a failed
                  // write threw out of this callback with no feedback.
                  try {
                    await ref
                        .read(profileRepositoryProvider)
                        .blockUser(myUid, targetUid);
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(context.l10n.couldntBlockRider(
                              mapFirestoreError(e, context.l10n))),
                        ),
                      );
                    }
                    return;
                  }
                  ref.invalidate(blockedUsersProvider);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(context.l10n.userBlocked)),
                    );
                    context.pop();
                  }
                } else if (value == 'report') {
                  ReportBottomSheet.show(
                    context,
                    reportedId: targetUid,
                    contentType: 'user',
                    contentId: targetUid,
                  );
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'report',
                  child: Text(context.l10n.reportUser),
                ),
                PopupMenuItem(
                  value: 'block',
                  child: Text(context.l10n.blockUser),
                ),
              ],
            ),
        ],
      ),
      body: profileAsync.when(
        loading: () => Center(
            child: CircularProgressIndicator(color: context.palette.primary)),
        error: (e, _) => ProfileLoadErrorView(
          failure: classifyProfileError(e),
          onRetry: () => ref.invalidate(profileProvider(targetUid)),
        ),
        data: (profile) {
          if (profile == null) {
            return Center(
              child: Text(
                  isMe
                      ? context.l10n.tapEditFinishSetting
                      : context.l10n.riderNotFound,
                  style: TextStyle(color: context.palette.textSecondary)),
            );
          }
          return _ProfileBody(profile: profile, isMe: isMe, myUid: myUid);
        },
      ),
    );
  }
}

class _ProfileBody extends ConsumerWidget {
  final UserProfileEntity profile;
  final bool isMe;
  final String? myUid;
  const _ProfileBody(
      {required this.profile, required this.isMe, required this.myUid});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final followerCount = ref.watch(followerCountProvider(profile.uid));
    final followingCount = ref.watch(followingCountProvider(profile.uid));
    final isFollowingAsync =
        isMe ? null : ref.watch(isFollowingProvider(profile.uid));

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.paddingMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Column(
              children: [
                UserAvatar(
                    photoUrl: profile.photoUrl,
                    name: profile.bestName,
                    radius: 44),
                const SizedBox(height: 12),
                Text(profile.bestName,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: context.palette.textPrimary)),
                if (profile.username != null)
                  Text('@${profile.username}',
                      style: TextStyle(
                          fontSize: 14, color: context.palette.textSecondary)),
                // bestName above already prefers the nickname, so only show
                // the real name separately when it isn't what's on top.
                if (profile.displayName.trim().isNotEmpty &&
                    profile.displayName.trim() != profile.bestName)
                  Text(profile.displayName.trim(),
                      style: TextStyle(
                          fontSize: 13, color: context.palette.textTertiary)),
                if (profile.bio != null && profile.bio!.trim().isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(profile.bio!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 13, color: context.palette.textSecondary)),
                ],
                if (profile.createdAt != null) ...[
                  const SizedBox(height: 8),
                  Text(
                      context.l10n.ridingWithUsSince(
                          DateFormat.yMMMM(kNumericLocale)
                              .format(profile.createdAt!)),
                      style: TextStyle(
                          fontSize: 12, color: context.palette.textTertiary)),
                ],
              ],
            ),
          ),
          // Follows and the follow QR are People; a rider with Community
          // off sees their own profile without them.
          if (ref.watch(appModulesProvider).people) ...[
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _CountStat(
                    label: context.l10n.followersLabel, value: followerCount),
                const SizedBox(width: 28),
                _CountStat(
                    label: context.l10n.followingLabel, value: followingCount),
              ],
            ),
            if (isMe) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => context.push('/profile/qr'),
                      icon: const Icon(Icons.qr_code_2, size: 18),
                      label: Text(context.l10n.myQrTitle),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => context.push('/profile/scan'),
                      icon: const Icon(Icons.qr_code_scanner, size: 18),
                      label: Text(context.l10n.scanQrAction),
                    ),
                  ),
                ],
              ),
            ],
          ],
          if (!isMe && myUid != null && isFollowingAsync != null) ...[
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: FollowButton(
                    targetUid: profile.uid,
                    variant: FollowButtonVariant.prominent,
                  ),
                ),
                // Chat is social: Simple mode keeps People without it.
                if (ref.watch(appModulesProvider).social) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () async {
                        try {
                          final chatId = await ref
                              .read(chatRepositoryProvider)
                              .getOrCreateChat(myUid!, profile.uid);
                          if (context.mounted) {
                            context.push('/chats/$chatId', extra: profile);
                          }
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                    Text(mapFirestoreError(e, context.l10n)),
                                persist: false,
                                action: SnackBarAction(
                                  label: context.l10n.report,
                                  onPressed: () => BugReportSheet.show(context),
                                ),
                              ),
                            );
                          }
                        }
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: context.palette.primary,
                        side: BorderSide(color: context.palette.primary),
                      ),
                      child: Text(context.l10n.message),
                    ),
                  ),
                ],
              ],
            ),
          ],
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  value: SpeedFormatter.distanceKm(
                      profile.totalDistanceKm * 1000,
                      imperial: ref.watch(maintenanceImperialProvider)),
                  label: context.l10n.totalDistanceLower,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                    value: '${profile.totalRides}',
                    label: context.l10n.ridesLogged),
              ),
            ],
          ),
          // Published since 2026-10-25; 0 until the rider's next ride syncs.
          if (profile.longestRideKm > 0 || profile.longestDayStreak > 0) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    value: SpeedFormatter.distanceKm(
                        profile.longestRideKm * 1000,
                        imperial: ref.watch(maintenanceImperialProvider)),
                    label: context.l10n.longestRideStat,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                      value: '${profile.longestDayStreak}',
                      label: context.l10n.dayStreakStat),
                ),
              ],
            ),
          ],
          if (isMe)
            _MyBadgesSection(fallbackIds: profile.badgeIds)
          else if (earnedBadgeFamiliesFromIds(profile.badgeIds)
              case final families when families.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text(context.l10n.badges,
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: context.palette.textPrimary)),
            const SizedBox(height: 12),
            BadgeGrid(families: families, readOnly: true),
          ],
          // The garage. Hidden outright — no placeholder, nothing to probe —
          // when this viewer isn't allowed to see it. The same decision is
          // re-made server-side in firestore.rules; this is the cosmetic half.
          if (canSeeBikes(
            viewerUid: myUid ?? '',
            ownerUid: profile.uid,
            visibility: profile.bikesVisibility,
            viewerFollowsOwner: isFollowingAsync?.valueOrNull ?? false,
          )) ...[
            const SizedBox(height: 24),
            _GarageSection(profile: profile, isMe: isMe),
          ],
          if (ref.watch(appModulesProvider).social) ...[
            const SizedBox(height: 24),
            OutlinedButton.icon(
              key: const Key('profile_shared_rides_button'),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      _SharedRidesScreen(profile: profile, isMe: isMe),
                ),
              ),
              icon: const Icon(Icons.ios_share, size: 18),
              label: Text(context.l10n.sharedRidesHeading),
            ),
          ],
        ],
      ),
    );
  }
}

/// The bikes list on a profile. For the signed-in rider this reads the local
/// garage (authoritative, works offline, includes bikes not yet synced); for
/// anyone else it reads the synced `users/{uid}/bikes` mirror, and renders
/// nothing at all if that read is refused or empty.
class _GarageSection extends ConsumerWidget {
  final UserProfileEntity profile;
  final bool isMe;
  const _GarageSection({required this.profile, required this.isMe});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bikesAsync = isMe
        ? ref.watch(garageProvider)
        : ref.watch(riderBikesProvider(profile.uid));

    final bikes = bikesAsync.valueOrNull ?? const <BikeEntity>[];
    // Someone else's empty/denied garage shows no section at all rather than
    // an empty-state that would leak "this rider has no bikes".
    if (!isMe && bikes.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                  isMe ? context.l10n.myGarageLower : context.l10n.garage,
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: context.palette.textPrimary)),
            ),
            if (isMe)
              Row(
                children: [
                  Icon(Icons.visibility_outlined,
                      size: 14, color: context.palette.textTertiary),
                  const SizedBox(width: 4),
                  Text(
                      bikesVisibilityLabel(
                          profile.bikesVisibility, context.l10n),
                      style: TextStyle(
                          fontSize: 12, color: context.palette.textTertiary)),
                ],
              ),
          ],
        ),
        if (isMe) ...[
          const SizedBox(height: 2),
          Text(context.l10n.whoCanSeeBikesChangeUnderEdit,
              style:
                  TextStyle(fontSize: 11, color: context.palette.textTertiary)),
        ],
        const SizedBox(height: 12),
        if (bikes.isEmpty)
          Text(context.l10n.noBikesYet,
              style:
                  TextStyle(fontSize: 13, color: context.palette.textTertiary))
        else
          for (final bike in bikes)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Container(
                padding: const EdgeInsets.all(AppDimensions.paddingMd),
                decoration: BoxDecoration(
                  boxShadow: context.panelShadow,
                  color: context.palette.surface,
                  borderRadius: BorderRadius.circular(context.shape.radiusMd),
                  border: Border.all(color: context.palette.border),
                ),
                child: Row(
                  children: [
                    Icon(Icons.two_wheeler,
                        size: 20, color: context.palette.primary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(bike.displayName,
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: context.palette.textPrimary)),
                          Text(
                            [
                              if (bike.cc != null) '${bike.cc}cc',
                              SpeedFormatter.distanceKm(bike.totalDistanceM,
                                  imperial:
                                      ref.watch(maintenanceImperialProvider)),
                            ].join(' · '),
                            style: TextStyle(
                                fontSize: 12,
                                color: context.palette.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }
}

/// Your own badges with progress, the grid the Rides tab's Badges view used
/// to show. Until local stats load it falls back to the earned ids on the
/// profile doc, so the section never flickers empty.
class _MyBadgesSection extends ConsumerWidget {
  final List<String> fallbackIds;
  const _MyBadgesSection({required this.fallbackIds});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(riderStatsProvider).valueOrNull;
    final families = stats != null
        ? withEarnedIds(computeBadgeProgress(stats), fallbackIds)
        : earnedBadgeFamiliesFromIds(fallbackIds);
    if (families.isEmpty) return const SizedBox.shrink();
    final badges = stats != null ? computeBadges(stats) : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: Text(context.l10n.badges,
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: context.palette.textPrimary)),
            ),
            if (badges != null)
              Text(
                context.l10n.badgesEarnedCount(
                    badges
                        .where(
                            (b) => b.earned || fallbackIds.contains(b.def.id))
                        .length,
                    badges.length),
                style: TextStyle(
                    fontSize: 11, color: context.palette.textTertiary),
              ),
          ],
        ),
        const SizedBox(height: 12),
        BadgeGrid(families: families, readOnly: stats == null),
      ],
    );
  }
}

/// The shared rides list on its own page, opened from the profile's button.
/// Re-reads the profile so a pin made here shows straight away.
class _SharedRidesScreen extends ConsumerWidget {
  final UserProfileEntity profile;
  final bool isMe;
  const _SharedRidesScreen({required this.profile, required this.isMe});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final live = ref.watch(profileProvider(profile.uid)).valueOrNull;
    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppBar(title: Text(context.l10n.sharedRidesHeading)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingMd),
        child: _SharedRidesSection(profile: live ?? profile, isMe: isMe),
      ),
    );
  }
}

/// The rider's shared rides this viewer may see (see
/// [riderSharedRidesProvider]), drawn as feed cards: pinned rides first in pin
/// order, then the rest under the Stats tab's sort chips. On your own profile
/// each card's menu pins or unpins it (up to [kMaxPinnedRides]).
class _SharedRidesSection extends ConsumerStatefulWidget {
  final UserProfileEntity profile;
  final bool isMe;
  const _SharedRidesSection({required this.profile, required this.isMe});

  @override
  ConsumerState<_SharedRidesSection> createState() =>
      _SharedRidesSectionState();
}

class _SharedRidesSectionState extends ConsumerState<_SharedRidesSection> {
  RideSort _sort = RideSort.recent;

  /// Optimistic vote/comment updates over the loaded rides, by id.
  final _patched = <String, SharedRideEntity>{};

  SharedRideEntity _current(SharedRideEntity ride) => _patched[ride.id] ?? ride;

  Future<void> _vote(SharedRideEntity ride, int value) async {
    final uid = ref.read(currentUserProvider)?.uid;
    if (uid == null) return;
    final before = _current(ride);
    setState(() => _patched[ride.id] = before.withVote(value));
    try {
      await ref.read(rideShareRepositoryProvider).vote(ride.id, uid, value);
    } catch (e, st) {
      reportSilently(e, st, where: 'profile.vote');
      if (mounted) setState(() => _patched[ride.id] = before);
    }
  }

  void _commentAdded(SharedRideEntity ride) {
    final current = _current(ride);
    setState(() =>
        _patched[ride.id] = current.copyWith(comments: current.comments + 1));
  }

  Future<void> _togglePin(String rideId) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    final next = togglePinnedRide(widget.profile.pinnedRideIds, rideId);
    if (next == null) {
      messenger.showSnackBar(
          SnackBar(content: Text(l10n.pinLimitReached(kMaxPinnedRides))));
      return;
    }
    try {
      await ref
          .read(profileRepositoryProvider)
          .setPinnedRides(widget.profile.uid, next);
    } catch (e) {
      messenger.showSnackBar(SnackBar(
          content: Text(l10n.couldntUpdatePins(mapFirestoreError(e, l10n)))));
    }
  }

  Widget _card(SharedRideEntity ride, {bool pinned = false}) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: SharedRideFeedCard(
          key: ValueKey(ride.id),
          ride: ride,
          pinned: pinned,
          onVote: (value) => _vote(ride, value),
          onCommentAdded: () => _commentAdded(ride),
          onTogglePin: widget.isMe ? () => _togglePin(ride.id) : null,
        ),
      );

  @override
  Widget build(BuildContext context) {
    final uid = widget.profile.uid;
    final pinIds = widget.profile.pinnedRideIds;
    final ridesAsync = ref.watch(riderSharedRidesProvider(uid));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ridesAsync.when(
          loading: () => Center(
              child: CircularProgressIndicator(color: context.palette.primary)),
          error: (e, _) => ErrorView(
            error: e,
            onRetry: () => ref.invalidate(riderSharedRidesProvider(uid)),
          ),
          data: (rides) {
            final byId = {for (final r in rides) r.id: r};
            // A pin older than the loaded page is fetched on its own; one the
            // viewer may not see (or a deleted share) fails and is skipped.
            final pinned = [
              for (final id in pinIds)
                if ((byId[id] ?? ref.watch(sharedRideProvider(id)).valueOrNull)
                    case final ride? when ride.userId == uid)
                  _current(ride),
            ];
            final rest = sortSharedRides([
              for (final r in rides)
                if (!pinIds.contains(r.id)) _current(r),
            ], _sort);
            if (pinned.isEmpty && rest.isEmpty) {
              return Text(context.l10n.noSharedRidesYet,
                  style: TextStyle(
                      fontSize: 13, color: context.palette.textTertiary));
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (pinned.isNotEmpty) ...[
                  EditorialLabel(context.l10n.pinnedRidesHeading),
                  const SizedBox(height: 8),
                  for (final ride in pinned) _card(ride, pinned: true),
                ],
                if (rest.length > 1) ...[
                  RideSortChips(
                      sort: _sort,
                      onChanged: (sort) => setState(() => _sort = sort)),
                  const SizedBox(height: 12),
                ],
                for (final ride in rest) _card(ride),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _CountStat extends ConsumerWidget {
  final String label;
  final AsyncValue<int> value;
  const _CountStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        Text(value.valueOrNull?.toString() ?? '—',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: context.palette.textPrimary)),
        Text(label,
            style:
                TextStyle(fontSize: 12, color: context.palette.textSecondary)),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  const _StatCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        boxShadow: context.panelShadow,
        color: context.palette.surface,
        borderRadius: BorderRadius.circular(context.shape.radiusMd),
        border: Border.all(color: context.palette.border),
      ),
      child: Column(
        children: [
          Text(value,
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: context.palette.textPrimary)),
          const SizedBox(height: 2),
          Text(label,
              style: TextStyle(
                  fontSize: 12, color: context.palette.textSecondary)),
        ],
      ),
    );
  }
}
