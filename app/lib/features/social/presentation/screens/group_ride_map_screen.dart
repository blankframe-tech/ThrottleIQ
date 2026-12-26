import 'dart:async';
import 'dart:io';

import 'package:audio_session/audio_session.dart';
import 'package:cloud_firestore/cloud_firestore.dart' show FirebaseException;
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:latlong2/latlong.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

import '../../../../core/utils/error_reporter.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/services/cloudinary_upload_service.dart';
import '../../../../core/services/last_known_position.dart';
import '../../../../core/services/loudspeaker_boost.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../ride/presentation/providers/ride_recording_provider.dart';
import '../../../ride/presentation/widgets/recording_gate.dart';
import '../../domain/entities/group_ride_entity.dart';
import '../../domain/utilities/group_ride_members.dart';
import '../../domain/utilities/group_ride_positions.dart';
import '../providers/group_ride_providers.dart';
import '../utils/group_ride_colors.dart';
import '../widgets/share_group_ride_code_sheet.dart';
import '../../../../shared/widgets/app_tile_layer.dart';
import '../../../../core/utils/firebase_error_mapper.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/utilities/group_ride_broadcast_gate.dart';

/// The shared live map for a group ride: every member as a differently
/// coloured marker, updating as they move.
class GroupRideMapScreen extends ConsumerStatefulWidget {
  final String groupRideId;

  /// Set by the `?start=1` query parameter that creating or joining a ride
  /// navigates with. The recording is started *here*, after the record screen
  /// has been torn down, rather than in the button — see the comment on
  /// [RideModeSelector]'s navigation for why that race matters.
  final bool autoStartRide;

  const GroupRideMapScreen({
    super.key,
    required this.groupRideId,
    this.autoStartRide = false,
  });

  @override
  ConsumerState<GroupRideMapScreen> createState() => _GroupRideMapScreenState();
}

class _GroupRideMapScreenState extends ConsumerState<GroupRideMapScreen> {
  final MapController _mapCtrl = MapController();

  static const _groupZoom = 14.0;

  /// Before any member has reported a position, open where this phone last
  /// was (no marker there), else on the world.
  Future<void> _frameLastKnown() async {
    if (_didInitialFit) return;
    final last = await lastKnownPosition();
    if (last != null && mounted && !_didInitialFit) {
      _mapCtrl.move(last, _groupZoom);
    }
  }

  Timer? _broadcastTimer;
  Duration _broadcastEvery = kGroupRideBroadcastInterval;

  /// What this device last published, for the movement/heartbeat gate
  /// ([shouldBroadcastPosition]).
  LatLng? _lastSentPosition;
  DateTime? _lastSentAt;

  /// Repaints the roster so "last seen 12s ago" keeps counting up even when
  /// nothing is arriving. Without it a group that all lost signal at once
  /// would sit frozen on whatever age it had when the last snapshot landed —
  /// stale data rendered as though it were current, which is exactly the
  /// failure this screen must not have.
  Timer? _staleTicker;

  StreamSubscription<Map<String, Map<String, dynamic>>>? _locationsSub;

  Map<String, Map<String, dynamic>> _locations = const {};

  /// Live positions come from polling the shared positions doc; false once
  /// the rules refused it (not deployed yet), then a listener is used.
  bool _sharedPositions = true;

  String? _locationError;
  bool _hasLocationPermission = false;
  bool _leaving = false;

  /// The creator took this rider off the ride while the map was open.
  bool _removed = false;

  // -- Voice notes ("Ride with friends" push-to-talk) --------------------

  final AudioRecorder _voiceRecorder = AudioRecorder();
  final AudioPlayer _voicePlayer = AudioPlayer();
  late final LoudspeakerBoost _voiceBoost =
      LoudspeakerBoost.forPlayer(_voicePlayer);
  final CloudinaryUploadService _uploadService = CloudinaryUploadService();

  /// Set once in [initState], synchronously — never null by the time the
  /// voice-notes listener can fire. Notes created at or before this moment
  /// are this ride's history from before the rider opened this screen, and
  /// must never auto-play — only notes strictly after it are "new".
  late final DateTime _screenOpenedAt;

  /// Every note id this device has already queued or explicitly skipped
  /// (its own echo), so a stream re-emission of the same list never
  /// replays or re-queues it.
  final Set<String> _seenVoiceNoteIds = {};
  final List<VoiceNoteEntity> _voiceNoteQueue = [];

  bool _isRecordingVoiceNote = false;

  /// The finger is on the talk button. Starting the mic takes several awaits,
  /// and a release during them must not leave it recording.
  bool _micHeld = false;
  bool _micStarting = false;

  /// The finger holding the talk button; a second one can't end the clip.
  int? _talkPointer;

  /// A clip started by a screen reader has no finger to lift, so leaving the
  /// app ends it.
  late final AppLifecycleListener _lifecycle;
  bool _isSendingVoiceNote = false;
  bool _isPlayingVoiceNote = false;
  bool _voiceNotesMuted = false;
  String? _playingVoiceNoteSender;
  String? _voiceNoteError;
  DateTime? _recordingStartedAt;
  String? _recordingPath;

  /// Only auto-fit the camera to the group once. After that the rider is in
  /// charge of the viewport — yanking it back every time somebody's marker
  /// moved would make the map unusable to pan.
  bool _didInitialFit = false;

  @override
  void initState() {
    super.initState();
    _screenOpenedAt = DateTime.now();
    _lifecycle = AppLifecycleListener(onHide: () {
      _talkPointer = null;
      _onMicUp();
    });
    // Provider mutation and permission prompts both have to wait until after
    // the first frame — neither is legal from initState.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _bootstrap();
    });
  }

  Future<void> _bootstrap() async {
    if (widget.autoStartRide) {
      final notifier = ref.read(rideRecordingProvider.notifier);
      // startRide() no-ops unless status is idle, so an already-recording
      // rider who opens a group ride keeps their ride instead of getting a
      // second one. A refused start is said out loud: this path used to fail
      // silently, leaving the rider on a group map with no ride recording.
      await notifier.startRide();
      if (!mounted) return;
      final result = ref.read(rideRecordingProvider);
      if (result.status != RecordingStatus.active &&
          result.status != RecordingStatus.paused) {
        showRecordingBlockedSnackBar(context, result);
      }
    }

    _shareLocation = await _confirmLocationSharing();
    if (!mounted) return;
    if (_shareLocation) {
      await _ensureLocationPermission();
      if (!mounted) return;
    } else {
      setState(() => _locationError = context.l10n.groupRideNotSharingLocation);
    }

    if (_removed) return;

    // Decides _sharedPositions (§104.2) before the first publish.
    await _pollPositions();
    if (!mounted || _removed) return;

    // Publish once immediately so the rest of the group sees this rider
    // without waiting a full interval, then keep it ticking.
    unawaited(_tick());
    _broadcastTimer = Timer.periodic(_broadcastEvery, (_) => _tick());
    _staleTicker = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted) return;
      setState(() {});
    });

    // The creator's open map keeps the ride "live" (lastActiveAt) even when
    // they aren't recording — see isGroupRideLive. Only the creator may
    // write the parent document, so nobody else tries.
    unawaited(_heartbeatIfCreator());
    _heartbeatTimer = Timer.periodic(
      kGroupRideHeartbeatInterval,
      (_) => _heartbeatIfCreator(),
    );
  }

  Timer? _heartbeatTimer;

  /// Whether this device publishes its position. Off until the rider agrees
  /// ([_confirmLocationSharing]); a rider who says no still sees the group.
  bool _shareLocation = false;

  /// One-time consent per ride before anything is published: the creator
  /// started the ride, and accepting an invite already asked
  /// ([groupRideLocationConsentProvider]); everyone else is asked here.
  Future<bool> _confirmLocationSharing() async {
    final uid = ref.read(currentUserProvider)?.uid;
    if (uid == null) return false;
    if (ref
        .read(groupRideLocationConsentProvider)
        .contains(widget.groupRideId)) {
      return true;
    }
    GroupRideEntity? ride;
    try {
      ride = await ref
          .read(groupRideProvider(widget.groupRideId).future)
          .timeout(const Duration(seconds: 8));
    } catch (e, st) {
      // Unknown creator: ask, below.
      reportSilently(e, st, where: 'groupRide.consentRideRead');
    }
    if (!mounted) return false;
    if (ride != null && ride.creatorId == uid) return true;

    final agreed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.l10n.groupRideShareLocationTitle),
        content: Text(dialogContext.l10n.groupRideShareLocationBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(dialogContext.l10n.notNow),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(dialogContext.l10n.shareAction),
          ),
        ],
      ),
    );
    if (agreed != true || !mounted) return false;
    ref
        .read(groupRideLocationConsentProvider.notifier)
        .update((ids) => {...ids, widget.groupRideId});
    return true;
  }

  /// Seen on the ride, then gone from it without leaving: removed. A change,
  /// not mere absence, so a cached copy from before joining can't trigger it.
  void _onRideChanged(GroupRideEntity? before, GroupRideEntity? after) {
    final uid = ref.read(currentUserProvider)?.uid;
    if (_removed || _leaving || uid == null || after == null) return;
    if (before == null || !before.memberIds.contains(uid)) return;
    if (after.creatorId == uid || after.memberIds.contains(uid)) return;
    _broadcastTimer?.cancel();
    _broadcastTimer = null;
    _staleTicker?.cancel();
    _heartbeatTimer?.cancel();
    _locationsSub?.cancel();
    _shareLocation = false;
    _voiceNotesMuted = true;
    _voiceNoteQueue.clear();
    if (_micHeld) _onMicUp();
    setState(() => _removed = true);
  }

  /// Publish, then (shared mode) poll: the poll then includes this rider's
  /// own new position.
  Future<void> _tick() async {
    await _broadcastPosition();
    if (_sharedPositions && mounted) await _pollPositions();
  }

  /// One read of the shared positions doc (issues §104.2). A
  /// `permission-denied` means the deployed rules predate it: switch to the
  /// `memberLocations` listener for good, as before §104.2.
  Future<void> _pollPositions() async {
    final repo = ref.read(groupRideRepositoryProvider);
    final ride = ref.read(groupRideProvider(widget.groupRideId)).valueOrNull;
    try {
      _onLocations(await repo.fetchLivePositions(widget.groupRideId, [
        if (ride != null) ...[ride.creatorId, ...ride.memberIds]
      ]));
    } on FirebaseException catch (e) {
      if (e.code != 'permission-denied' || !mounted || !_sharedPositions) {
        return;
      }
      _sharedPositions = false;
      _locationsSub = repo.streamMemberLocations(widget.groupRideId).listen(
        _onLocations,
        onError: (Object e) {
          if (!mounted) return;
          setState(() => _locationError = context.l10n
              .livePositionsUnavailable(mapFirestoreError(e, context.l10n)));
        },
      );
    } catch (_) {/* offline: keep the last positions; staleness shows it */}
  }

  void _onLocations(Map<String, Map<String, dynamic>> locations) {
    if (!mounted) return;
    setState(() => _locations = locations);
    // Bigger group, slower ticks (§104.2); restart only on a change, and
    // never after _leave() stopped publishing (timer null).
    final every = groupRideBroadcastInterval(locations.length);
    if (every == _broadcastEvery) return;
    _broadcastEvery = every;
    if (_broadcastTimer == null) return;
    _broadcastTimer!.cancel();
    _broadcastTimer = Timer.periodic(every, (_) => _tick());
  }

  Future<void> _heartbeatIfCreator() async {
    final uid = ref.read(currentUserProvider)?.uid;
    final ride = ref.read(groupRideProvider(widget.groupRideId)).valueOrNull;
    if (uid == null || ride == null) return;
    if (ride.creatorId != uid || ride.status != GroupRideStatus.active) return;
    try {
      await ref.read(groupRideRepositoryProvider).heartbeat(widget.groupRideId);
    } catch (e, st) {
      // Next beat is minutes away; cutoff is hours.
      reportSilently(e, st, where: 'groupRide.heartbeat');
    }
  }

  /// Back to the ride cockpit (speed, distance, End). Pops when the map was
  /// pushed from it; otherwise (the map was the start-flow's destination via
  /// `go`) replaces the route — the group map stays reachable from the
  /// cockpit's "Group talk" pill.
  void _openRideStats() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/ride/active');
    }
  }

  Future<void> _ensureLocationPermission() async {
    try {
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (!mounted) return;
      final granted = perm == LocationPermission.always ||
          perm == LocationPermission.whileInUse;
      setState(() {
        _hasLocationPermission = granted;
        // Not fatal: without permission this rider can still watch everyone
        // else move, they just don't appear on the group's maps.
        _locationError =
            granted ? null : context.l10n.locationPermissionOffGroup;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _hasLocationPermission = false;
        _locationError = context.l10n.locationUnavailable(e);
      });
    }
  }

  /// Resolves this device's current position, preferring the ride recorder's
  /// own fix when a ride is being recorded (it already has a hot GPS stream —
  /// asking Geolocator for a second independent fix would burn battery for a
  /// position we already have).
  Future<LatLng?> _resolvePosition() async {
    final recorded = ref.read(rideRecordingProvider).currentPosition;
    if (recorded != null) return recorded;
    if (!_hasLocationPermission) return null;
    try {
      final pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );
      return LatLng(pos.latitude, pos.longitude);
    } catch (_) {
      // Timeout / no fix / services turned off mid-ride. Skip this tick; the
      // rider's marker simply goes stale, which is the honest rendering.
      return null;
    }
  }

  Future<void> _broadcastPosition() async {
    final uid = ref.read(currentUserProvider)?.uid;
    if (uid == null || !_shareLocation) return;

    final position = await _resolvePosition();
    if (!mounted) return;
    // An ended ride keeps nobody's location; publishing would put it back.
    if (ref.read(groupRideProvider(widget.groupRideId)).valueOrNull?.status ==
        GroupRideStatus.completed) {
      _broadcastTimer?.cancel();
      _broadcastTimer = null;
      return;
    }
    if (position == null) return;

    // Parked or crawling: skip the write unless the heartbeat is due
    // (issues §90.A2) — every publish is billed against every member's
    // listener.
    final now = DateTime.now();
    if (!shouldBroadcastPosition(
      current: position,
      now: now,
      lastSent: _lastSentPosition,
      lastSentAt: _lastSentAt,
      minMoveMeters: kGroupRideMinMoveMeters,
    )) {
      return;
    }

    try {
      await ref.read(groupRideRepositoryProvider).updateMemberLocation(
            groupRideId: widget.groupRideId,
            userId: uid,
            lat: position.latitude,
            lng: position.longitude,
            shared: _sharedPositions,
          );
      _lastSentPosition = position;
      _lastSentAt = now;
    } catch (_) {
      // Not reported: in a dead zone this fails every tick. A single dropped publish is not worth a visible error — the next tick
      // retries (the gate stays open since nothing was recorded as sent), and
      // the staleness badge already tells the group this rider has gone
      // quiet.
    }
  }

  /// Creator only: takes a rider off the ride for good (they cannot rejoin).
  Future<void> _removeRider(GroupRideMember member) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title:
            Text(dialogContext.l10n.groupRideRemoveRiderTitle(member.userName)),
        content: Text(dialogContext.l10n.groupRideRemoveRiderBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(dialogContext.l10n.cancelAction),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(dialogContext.l10n.remove,
                style: TextStyle(color: dialogContext.palette.danger)),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;

    try {
      await ref.read(groupRideRepositoryProvider).removeMember(
            groupRideId: widget.groupRideId,
            userId: member.userId,
          );
    } catch (e, st) {
      reportSilently(e, st, where: 'groupRide.removeRider');
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
            SnackBar(content: Text(mapFirestoreError(e, context.l10n))));
    }
  }

  Future<void> _leave() async {
    // Nothing left to leave, and the rules refuse the write.
    if (_removed) return context.go('/home/record');
    final uid = ref.read(currentUserProvider)?.uid;
    if (uid == null || _leaving) return;

    // For the creator, leaving ends the ride for everybody.
    final ride = ref.read(groupRideProvider(widget.groupRideId)).valueOrNull;
    final endsForAll = ride != null &&
        ride.creatorId == uid &&
        ride.status != GroupRideStatus.completed;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(endsForAll
            ? dialogContext.l10n.groupRideEndForAllTitle
            : dialogContext.l10n.leaveGroupRide),
        content: Text(endsForAll
            ? dialogContext.l10n.groupRideEndForAllBody
            : dialogContext.l10n.othersStopSeeingPosition),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(dialogContext.l10n.stay),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(dialogContext.l10n.leave,
                style: TextStyle(color: dialogContext.palette.danger)),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;

    setState(() => _leaving = true);
    // Stop publishing before the membership write — otherwise an in-flight
    // tick could re-create the location document we're about to delete.
    _broadcastTimer?.cancel();
    _broadcastTimer = null;

    try {
      await ref.read(groupRideRepositoryProvider).leaveGroupRide(
            groupRideId: widget.groupRideId,
            userId: uid,
          );
    } catch (e) {
      if (!mounted) return;
      setState(() => _leaving = false);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(
            content: Text(context.l10n
                .couldntLeave(mapFirestoreError(e, context.l10n)))));
      return;
    }
    if (!mounted) return;
    context.go('/home/record');
  }

  // ---------------------------------------------------------------------
  // Voice notes
  // ---------------------------------------------------------------------

  /// Runs off [voiceNotesProvider] via `ref.listen` in [build] — see the
  /// call site. Queues any note that is new since this screen opened and
  /// wasn't sent by this device, then kicks the playback queue if it's
  /// idle. A note with no `createdAt` yet (the writer's own pre-round-trip
  /// echo) is left unseen on purpose: it re-emits with a real timestamp
  /// moments later and is picked up then, rather than being misjudged as
  /// "old" or "new" from a null.
  void _onVoiceNotesChanged(List<VoiceNoteEntity> notes) {
    final myUid = ref.read(currentUserProvider)?.uid;

    for (final note in notes) {
      if (_seenVoiceNoteIds.contains(note.id)) continue;
      final createdAt = note.createdAt;
      if (createdAt == null) continue;
      if (!createdAt.isAfter(_screenOpenedAt)) {
        _seenVoiceNoteIds.add(note.id);
        continue;
      }
      _seenVoiceNoteIds.add(note.id);
      if (note.senderId != myUid && !_voiceNotesMuted) {
        _voiceNoteQueue.add(note);
      }
    }

    if (!_isPlayingVoiceNote) unawaited(_playNextVoiceNote());
  }

  Future<void> _playNextVoiceNote() async {
    if (_voiceNoteQueue.isEmpty || _isPlayingVoiceNote || _voiceNotesMuted) {
      return;
    }
    final note = _voiceNoteQueue.removeAt(0);
    if (mounted) {
      setState(() {
        _isPlayingVoiceNote = true;
        _playingVoiceNoteSender = note.senderName;
      });
    }

    try {
      final session = await AudioSession.instance;
      await session.configure(AudioSessionConfiguration(
        avAudioSessionCategory: AVAudioSessionCategory.playback,
        avAudioSessionCategoryOptions:
            AVAudioSessionCategoryOptions.allowBluetooth |
                AVAudioSessionCategoryOptions.allowBluetoothA2dp,
        avAudioSessionMode: AVAudioSessionMode.defaultMode,
        // Said outright: otherwise the player keeps the phone-call attributes
        // set by the last recording, and Android uses the quiet earpiece.
        androidAudioAttributes: const AndroidAudioAttributes(
          // Not speech: for speech, just_audio doubles the player volume after
          // every navigation prompt, undoing the cut for a headset.
          contentType: AndroidAudioContentType.music,
          usage: AndroidAudioUsage.media,
        ),
      ));
      await session.setActive(true);
      await _voicePlayer.setVolume(1);
      final loud = await _voiceBoost.start();
      // A headset that joined meanwhile gets the original at full gain.
      if (!loud) await _voicePlayer.setVolume(1);
      await _loadVoiceNote(note.audioUrl, louder: loud);
      await _playToEnd().timeout(note.durationMs > 0
          ? Duration(milliseconds: note.durationMs, seconds: 15)
          : const Duration(seconds: 70));
    } catch (e, st) {
      reportSilently(e, st, where: 'groupRide.playVoiceNote');
      // A clip that fails to load/play is skipped rather than stalling the
      // rest of the queue — one bad URL must not silence the whole group.
    } finally {
      // §78.10: after a clip completes just_audio leaves `playing == true`,
      // and play() on an already-playing player returns immediately. Without
      // this stop(), every clip after the first returned at once and the
      // next setUrl() cut it off. stop() resets `playing` so the next clip's
      // play() waits for it to finish.
      try {
        await _voicePlayer.stop();
      } catch (e, st) {
        reportSilently(e, st, where: 'groupRide.voicePlayerStop');
      }
      await _voiceBoost.stop();
      await _deactivateVoiceAudioSession();
      if (mounted) {
        setState(() {
          _isPlayingVoiceNote = false;
          _playingVoiceNoteSender = null;
        });
      }
      unawaited(_playNextVoiceNote());
    }
  }

  /// Needs a timeout: play() never completes if the network drops mid-clip,
  /// which would hold the queue and the raised volume.
  Future<void> _playToEnd() async {
    await _voicePlayer.play();
    // play() returns at once if the player was already `playing`, so also wait
    // for the clip. Paused counts as finished: talking or another app took the
    // audio.
    await _voicePlayer.playerStateStream.firstWhere((s) =>
        !s.playing ||
        s.processingState == ProcessingState.completed ||
        s.processingState == ProcessingState.idle);
  }

  Future<void> _loadVoiceNote(String url, {required bool louder}) async {
    if (louder) {
      try {
        await _voicePlayer
            .setUrl(louderClipUrl(url))
            .timeout(const Duration(seconds: 6));
        return;
      } catch (e, st) {
        // Quieter beats lost.
        reportSilently(e, st, where: 'groupRide.louderVoiceNote');
        _voiceBoost.clipIsPlain();
        // Drops the unfinished load, which the next one would wait for.
        await _voicePlayer.stop();
        await _voicePlayer.setVolume(1);
      }
    }
    await _voicePlayer.setUrl(url).timeout(const Duration(seconds: 20));
  }

  Future<void> _deactivateVoiceAudioSession() async {
    try {
      final session = await AudioSession.instance;
      await session.setActive(
        false,
        avAudioSessionSetActiveOptions:
            AVAudioSessionSetActiveOptions.notifyOthersOnDeactivation,
      );
    } catch (e, st) {
      // Best-effort.
      reportSilently(e, st, where: 'groupRide.deactivateAudioSession');
    }
  }

  void _toggleVoiceNotesMuted() {
    setState(() {
      _voiceNotesMuted = !_voiceNotesMuted;
      if (_voiceNotesMuted) _voiceNoteQueue.clear();
    });
  }

  Future<void> _onMicDown() async {
    _micHeld = true;
    if (_micStarting) return;
    _micStarting = true;
    try {
      await _startRecordingVoiceNote();
    } finally {
      _micStarting = false;
    }
  }

  void _onMicUp() {
    _micHeld = false;
    // The pointer-up still arrives after the screen is gone; dispose() has
    // stopped the recorder by then.
    if (!mounted) return;
    unawaited(_stopRecordingVoiceNoteAndSend());
  }

  void _onTalkPointerDown(PointerDownEvent event) {
    if (_talkPointer != null) return;
    _talkPointer = event.pointer;
    unawaited(_onMicDown());
  }

  void _onTalkPointerEnd(PointerEvent event) {
    if (event.pointer != _talkPointer) return;
    _talkPointer = null;
    _onMicUp();
  }

  /// A screen reader can't hold, so its double-tap starts and the next sends.
  void _toggleTalk() {
    if (_isRecordingVoiceNote || _micStarting) {
      _onMicUp();
    } else {
      unawaited(_onMicDown());
    }
  }

  /// Starts recording on press-down. Mirrors this screen's other permission
  /// flows (see [_ensureLocationPermission]): a denial degrades to a
  /// non-fatal banner, never a crash. Goes through `permission_handler`
  /// exclusively — checking `.status` before `.request()` — so `record`'s
  /// own internal permission check sees an already-granted status and never
  /// fires a second native prompt.
  Future<void> _startRecordingVoiceNote() async {
    if (_isRecordingVoiceNote || _isSendingVoiceNote) return;
    if (mounted) setState(() => _voiceNoteError = null);

    var status = await Permission.microphone.status;
    if (!status.isGranted) {
      status = await Permission.microphone.request();
    }
    if (!mounted) return;
    if (!status.isGranted) {
      setState(() => _voiceNoteError = context.l10n.microphoneAccessOffCan);
      return;
    }
    // Let go while the permission dialog was up.
    if (!_micHeld) return;

    try {
      final session = await AudioSession.instance;
      await session.configure(AudioSessionConfiguration(
        avAudioSessionCategory: AVAudioSessionCategory.playAndRecord,
        avAudioSessionCategoryOptions:
            AVAudioSessionCategoryOptions.allowBluetooth |
                AVAudioSessionCategoryOptions.allowBluetoothA2dp |
                AVAudioSessionCategoryOptions.defaultToSpeaker,
        avAudioSessionMode: AVAudioSessionMode.voiceChat,
        androidAudioAttributes: const AndroidAudioAttributes(
          contentType: AndroidAudioContentType.speech,
          usage: AndroidAudioUsage.voiceCommunication,
        ),
      ));
      await session.setActive(true);

      final dir = await getTemporaryDirectory();
      final path =
          '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.m4a';
      await _voiceRecorder.start(
        const RecordConfig(encoder: AudioEncoder.aacLc),
        path: path,
      );
      if (!mounted || !_micHeld) {
        try {
          await _voiceRecorder.stop();
          await File(path).delete();
        } catch (e, st) {
          reportSilently(e, st, where: 'groupRide.discardVoiceNote');
        }
        await _deactivateVoiceAudioSession();
        return;
      }
      setState(() {
        _isRecordingVoiceNote = true;
        _recordingStartedAt = DateTime.now();
        _recordingPath = path;
      });
    } catch (e) {
      await _deactivateVoiceAudioSession();
      if (!mounted) return;
      setState(() => _voiceNoteError = context.l10n.couldntStartRecording(e));
    }
  }

  /// Stops on release (or on the touch being cancelled) and sends the
  /// clip. A clip under 800ms is treated as an accidental tap — released
  /// and discarded with no error shown, never uploaded.
  Future<void> _stopRecordingVoiceNoteAndSend() async {
    if (!_isRecordingVoiceNote) return;
    final startedAt = _recordingStartedAt;
    if (mounted) setState(() => _isRecordingVoiceNote = false);

    String? path;
    try {
      path = await _voiceRecorder.stop();
    } catch (e, st) {
      reportSilently(e, st, where: 'groupRide.stopVoiceRecorder');
      path = _recordingPath;
    }
    await _deactivateVoiceAudioSession();

    if (path == null || startedAt == null) return;
    final file = File(path);
    final duration = DateTime.now().difference(startedAt);

    if (duration.inMilliseconds < 800) {
      unawaited(file.delete().catchError((_) => file));
      return;
    }

    final user = ref.read(currentUserProvider);
    final uid = user?.uid;
    if (uid == null) {
      unawaited(file.delete().catchError((_) => file));
      return;
    }

    if (mounted) setState(() => _isSendingVoiceNote = true);
    try {
      final url = await _uploadService.uploadAudio(
        file,
        // `<kind>/<uid>/...`: the Cloudinary ledger rule and the account-
        // deletion sweep only accept assets in the uploader's own folder
        // (issues §90.D2).
        folder: 'voiceNotes/$uid/${widget.groupRideId}',
      );
      final senderName = (user?.displayName ?? '').trim().isEmpty
          ? 'Rider'
          : user!.displayName!.trim();
      await ref.read(groupRideRepositoryProvider).sendVoiceNote(
            groupRideId: widget.groupRideId,
            senderId: uid,
            senderName: senderName,
            senderPhotoUrl: user?.photoURL ?? '',
            audioUrl: url,
            durationMs: duration.inMilliseconds,
          );
    } catch (e) {
      if (mounted) {
        setState(() => _voiceNoteError = context.l10n
            .couldntSendVoiceNote(mapFirestoreError(e, context.l10n)));
      }
    } finally {
      unawaited(file.delete().catchError((_) => file));
      if (mounted) setState(() => _isSendingVoiceNote = false);
    }
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _broadcastTimer?.cancel();
    _staleTicker?.cancel();
    _heartbeatTimer?.cancel();
    _locationsSub?.cancel();
    // Best-effort: if the rider navigates away mid-hold there is nobody left
    // to send the clip to anyway, so the recording is simply abandoned
    // rather than raced to finish.
    if (_isRecordingVoiceNote) {
      unawaited(_voiceRecorder.stop());
    }
    _voiceRecorder.dispose();
    _voiceNoteQueue.clear();
    unawaited(_voiceBoost.stop());
    _voicePlayer.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------
  // View model
  // ---------------------------------------------------------------------

  /// Merges the ride's roster with the live location subcollection into one
  /// ordered list. [roster] arrives already ordered by uid out of
  /// `mergeGroupRideMembers` — not by join time or list order — so a member's
  /// colour index (and therefore their colour) can't shift when somebody else
  /// joins or leaves.
  List<_MemberView> _buildMembers(List<GroupRideMember> roster, String? myUid) {
    final ordered = roster;

    return [
      for (var i = 0; i < ordered.length; i++)
        _memberView(ordered[i], i, myUid),
    ];
  }

  _MemberView _memberView(GroupRideMember member, int index, String? myUid) {
    final freshest = _freshestFor(member);
    return _MemberView(
      member: member,
      color: colorForMember(member.userId, index),
      isMe: member.userId == myUid,
      position: freshest?.position,
      lastUpdate: freshest?.updatedAt,
    );
  }

  /// A member who has never published anything has no position at all —
  /// null (rather than 0,0) is what keeps them off the map instead of pinned
  /// in the Gulf of Guinea.
  MemberPosition? _freshestFor(GroupRideMember member) =>
      freshestMemberPosition(
        firestore: _locations[member.userId],
        rosterLat: member.currentLat,
        rosterLng: member.currentLng,
        rosterUpdatedAt: member.lastLocationUpdate,
      );

  void _fitToMembers(List<_MemberView> members) {
    final points = [
      for (final m in members)
        if (m.position != null) m.position!,
    ];
    if (points.isEmpty) return;
    try {
      if (points.length == 1) {
        _mapCtrl.move(points.first, 16);
      } else {
        _mapCtrl.fitCamera(
          CameraFit.bounds(
            bounds: LatLngBounds.fromPoints(points),
            padding: const EdgeInsets.all(64),
            maxZoom: 16,
          ),
        );
      }
    } catch (_) {/* controller not attached to a map yet */}
  }

  // ---------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final rideAsync = ref.watch(groupRideProvider(widget.groupRideId));
    final rosterAsync = ref.watch(groupRideMembersProvider(widget.groupRideId));
    // Only for the AppBar's share action below — the body still switches on
    // rideAsync directly so loading/error states render as before.
    final rideForActions = _removed ? null : rideAsync.valueOrNull;
    final myUid = ref.watch(currentUserProvider)?.uid;
    final recording = ref.watch(rideRecordingProvider.select((s) =>
        s.status == RecordingStatus.active ||
        s.status == RecordingStatus.paused));

    // Side effect only — the roster/map above never renders voice notes
    // directly, this just feeds the playback queue. Riverpod dedupes
    // repeated registration of the same listener across rebuilds, so this
    // is safe to call on every build.
    ref.listen<AsyncValue<List<VoiceNoteEntity>>>(
      voiceNotesProvider(widget.groupRideId),
      (previous, next) {
        final notes = next.valueOrNull;
        if (notes != null) _onVoiceNotesChanged(notes);
      },
    );
    ref.listen(
      groupRideProvider(widget.groupRideId),
      (prev, next) => _onRideChanged(prev?.valueOrNull, next.valueOrNull),
    );

    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppBar(
        // Reached with go() from "Invite friends", so there may be nothing to
        // pop back to.
        leading: BackButton(
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/home/record'),
        ),
        title: Text(context.l10n.groupRide),
        actions: [
          if (recording)
            IconButton(
              tooltip: context.l10n.groupRideRideStats,
              onPressed: _openRideStats,
              icon: const Icon(Icons.speed),
            ),
          if (rideForActions != null &&
              rideForActions.status == GroupRideStatus.active &&
              rideForActions.joinCode.isNotEmpty)
            IconButton(
              tooltip: context.l10n.shareRideCodeButtonTooltip,
              onPressed: () => ShareGroupRideCodeSheet.show(
                context,
                code: rideForActions.joinCode,
                rideName: rideForActions.name,
              ),
              icon: const Icon(Icons.ios_share),
            ),
          TextButton(
            onPressed: _leaving ? null : _leave,
            child: Text(context.l10n.leave,
                style: TextStyle(color: context.palette.danger)),
          ),
        ],
      ),
      body: _removed
          ? _ErrorState(message: context.l10n.joinRideRemoved)
          : rideAsync.when(
              loading: () => Center(
                  child: CircularProgressIndicator(
                      color: context.palette.primary)),
              error: (e, _) =>
                  _ErrorState(message: mapFirestoreError(e, context.l10n)),
              data: (ride) {
                if (ride == null) {
                  return _ErrorState(
                    message: context.l10n.thisGroupRideNo,
                  );
                }

                // The roster lives at `groupRides/{id}/members/{uid}`. A ride created
                // before it moved there carries its members inline on the ride
                // document instead, so both are read and the subcollection wins.
                // A roster stream that hasn't arrived (or that errored) leaves the
                // legacy list showing rather than emptying the map.
                final members = _buildMembers(
                  mergeGroupRideMembers(
                    legacy: ride.members,
                    fromSubcollection: rosterAsync.valueOrNull ?? const [],
                  ),
                  myUid,
                );

                if (!_didInitialFit && members.any((m) => m.position != null)) {
                  _didInitialFit = true;
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (!mounted) return;
                    _fitToMembers(members);
                  });
                }

                final canRemove = ride.creatorId == myUid &&
                    ride.status != GroupRideStatus.completed;

                return Column(
                  children: [
                    if (ride.status == GroupRideStatus.completed)
                      _Banner(message: context.l10n.joinRideAlreadyEnded),
                    for (final message in [_locationError, _voiceNoteError]
                        .whereType<String>())
                      _Banner(message: message),
                    Expanded(
                      flex: 3,
                      child: Stack(
                        children: [
                          _buildMap(members),
                          if (members.every((m) => m.position == null))
                            const Positioned(
                              left: 0,
                              right: 0,
                              bottom: 12,
                              child: _NoPositionsHint(),
                            ),
                          Positioned(
                            right: 12,
                            bottom: 12,
                            child: FloatingActionButton.small(
                              heroTag: 'group-ride-fit',
                              tooltip: context.l10n.groupRideShowEveryone,
                              onPressed: () => _fitToMembers(members),
                              backgroundColor: context.palette.surface,
                              child: Icon(Icons.center_focus_strong,
                                  color: context.palette.textPrimary),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: _MemberList(
                        members: members,
                        onRemove: canRemove ? _removeRider : null,
                      ),
                    ),
                    _buildVoiceNoteBar(),
                  ],
                );
              },
            ),
    );
  }

  Widget _buildVoiceNoteBar() {
    final busy = _isSendingVoiceNote;
    final label = _isRecordingVoiceNote
        ? context.l10n.recordingReleaseSend
        : busy
            ? context.l10n.sending
            : _playingVoiceNoteSender != null
                ? context.l10n.playing(_playingVoiceNoteSender!)
                : context.l10n.holdTalk;
    final accent = _isRecordingVoiceNote
        ? context.palette.danger
        : context.palette.primary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: context.palette.surface,
        border: Border(top: BorderSide(color: context.palette.border)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Semantics(
                button: true, onTap: _toggleTalk,
                // Listener, like HoldToStartButton: a tap recognizer gives up
                // when the thumb slides, cutting the clip mid-sentence.
                child: Listener(
                  onPointerDown: _onTalkPointerDown,
                  onPointerUp: _onTalkPointerEnd,
                  onPointerCancel: _onTalkPointerEnd,
                  child: Container(
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.1),
                      borderRadius:
                          BorderRadius.circular(context.shape.radiusLg),
                      border: Border.all(color: accent),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (busy)
                          SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: accent),
                          )
                        else
                          Icon(
                            _isRecordingVoiceNote ? Icons.mic : Icons.mic_none,
                            color: accent,
                            size: 20,
                          ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontWeight: FontWeight.w600, color: accent),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              onPressed: _toggleVoiceNotesMuted,
              tooltip: _voiceNotesMuted
                  ? context.l10n.unmuteVoiceNotes
                  : context.l10n.muteVoiceNotes,
              icon: Icon(
                _voiceNotesMuted ? Icons.volume_off : Icons.volume_up,
                color: _voiceNotesMuted
                    ? context.palette.textTertiary
                    : context.palette.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMap(List<_MemberView> members) {
    final me = members.where((m) => m.isMe && m.position != null);
    final start = me.isNotEmpty
        ? me.first.position
        : members
            .firstWhere(
              (m) => m.position != null,
              orElse: () => _MemberView.empty,
            )
            .position;

    return FlutterMap(
      mapController: _mapCtrl,
      options: MapOptions(
        initialCenter: start ?? worldViewCenter,
        initialZoom: start == null ? worldViewZoom : _groupZoom,
        onMapReady: _frameLastKnown,
      ),
      children: [
        const AppTileLayer(),
        MarkerLayer(
          markers: [
            for (final m in members)
              // Members with no position at all are skipped entirely rather
              // than drawn somewhere arbitrary — the roster below says why
              // they're missing.
              if (m.position != null)
                Marker(
                  point: m.position!,
                  width: 44,
                  height: 44,
                  child: _MemberMarker(view: m),
                ),
          ],
        ),
      ],
    );
  }
}

/// One member, merged from the roster and the live location subcollection.
class _MemberView {
  final GroupRideMember member;
  final Color color;
  final bool isMe;
  final LatLng? position;
  final DateTime? lastUpdate;

  const _MemberView({
    required this.member,
    required this.color,
    required this.isMe,
    required this.position,
    required this.lastUpdate,
  });

  static final _MemberView empty = _MemberView(
    member: GroupRideMember(
      userId: '',
      userName: '',
      userPhotoUrl: '',
      joinedAt: DateTime.fromMillisecondsSinceEpoch(0),
    ),
    color: kGroupRideMemberPalette.first,
    isMe: false,
    position: null,
    lastUpdate: null,
  );

  bool get isPending => member.status == GroupRideMemberStatus.pending;
  bool get isDeclined => member.status == GroupRideMemberStatus.declined;

  Duration? get age =>
      lastUpdate == null ? null : DateTime.now().difference(lastUpdate!);

  bool get isStale {
    final a = age;
    return a == null || a > kGroupRideStaleAfter;
  }

  String get initial {
    final name = member.userName.trim();
    return name.isEmpty ? '?' : name.substring(0, 1).toUpperCase();
  }

  /// Human "last seen" text. Never claims a position is current when it
  /// isn't: no timestamp at all reads as "position age unknown", not "now".
  String lastSeenLabel(AppLocalizations l10n) {
    if (position == null) return l10n.groupRideNoPosition;
    final a = age;
    if (a == null) return l10n.groupRidePositionAgeUnknown;
    if (a.inSeconds < 10) return l10n.feedLiveBadge;
    return l10n.groupRideLastSeen(a.inSeconds < 60
        ? l10n.timeAgoSeconds('${a.inSeconds}')
        : a.inMinutes < 60
            ? l10n.timeAgoMinutes('${a.inMinutes}')
            : l10n.timeAgoHours('${a.inHours}'));
  }
}

class _MemberMarker extends StatelessWidget {
  final _MemberView view;
  const _MemberMarker({required this.view});

  @override
  Widget build(BuildContext context) {
    final dot = Container(
      width: 28,
      height: 28,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        // A stale marker is drawn washed out rather than removed — "he was
        // here 40 seconds ago" is useful; silently showing it as current is
        // not.
        color: view.isStale ? view.color.withValues(alpha: 0.45) : view.color,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.25), blurRadius: 4),
        ],
      ),
      child: Text(
        view.initial,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w800,
          color: onMemberColor(view.color),
        ),
      ),
    );

    if (!view.isMe) return Center(child: dot);

    // The signed-in rider gets a ring around their dot so they can find
    // themselves in a cluster of similarly-sized markers at a glance.
    return Center(
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: view.color, width: 2),
          color: Colors.white.withValues(alpha: 0.35),
        ),
        child: dot,
      ),
    );
  }
}

class _MemberList extends StatelessWidget {
  final List<_MemberView> members;
  final void Function(GroupRideMember member)? onRemove;

  const _MemberList({required this.members, this.onRemove});

  Widget _row(_MemberView m) => _MemberRow(
        view: m,
        onLongPress:
            onRemove == null || m.isMe ? null : () => onRemove!(m.member),
      );

  @override
  Widget build(BuildContext context) {
    if (members.isEmpty) {
      // Shouldn't happen (the creator is always a member) but a roster that
      // came back empty must render as an explanation, not an empty void.
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingLg),
          child: Text(
            context.l10n.nobodyThisRideYet,
            style: TextStyle(color: context.palette.textSecondary),
          ),
        ),
      );
    }

    final joined = members.where((m) => !m.isPending && !m.isDeclined).toList();
    final pending = members.where((m) => m.isPending).toList();

    return Container(
      decoration: BoxDecoration(
        color: context.palette.surface,
        border: Border(top: BorderSide(color: context.palette.border)),
      ),
      child: ListView(
        padding: const EdgeInsets.all(AppDimensions.paddingMd),
        children: [
          Text(
            context.l10n.ridingJoined(joined.length),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: context.palette.textSecondary,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          for (final m in joined) _row(m),
          if (pending.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              context.l10n.invitedWaiting(pending.length),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: context.palette.textSecondary,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 8),
            for (final m in pending) _row(m),
          ],
        ],
      ),
    );
  }
}

class _MemberRow extends StatelessWidget {
  final _MemberView view;
  final VoidCallback? onLongPress;
  const _MemberRow({required this.view, this.onLongPress});

  @override
  Widget build(BuildContext context) {
    final subtitle = view.isPending
        ? context.l10n.hasntJoinedYet
        : view.lastSeenLabel(context.l10n);

    return InkWell(
      onLongPress: onLongPress,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Container(
              width: 22,
              height: 22,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: view.isPending
                    ? view.color.withValues(alpha: 0.25)
                    : view.color,
              ),
              child: Text(
                view.initial,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: onMemberColor(view.color),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                view.isMe
                    ? context.l10n.you(view.member.userName)
                    : view.member.userName,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: context.palette.textPrimary,
                ),
              ),
            ),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: (!view.isPending && view.isStale)
                    ? context.palette.attention
                    : context.palette.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  final String message;
  const _Banner({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: context.palette.attention.withValues(alpha: 0.14),
      child: Row(
        children: [
          Icon(Icons.info_outline, size: 18, color: context.palette.attention),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style:
                  TextStyle(fontSize: 12, color: context.palette.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

class _NoPositionsHint extends StatelessWidget {
  const _NoPositionsHint();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 24),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          boxShadow: context.panelShadow,
          color: context.palette.surface,
          borderRadius: BorderRadius.circular(context.shape.radiusMd),
          border: Border.all(color: context.palette.border),
        ),
        child: Text(
          context.l10n.waitingFirstPosition,
          style: TextStyle(fontSize: 12, color: context.palette.textSecondary),
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  const _ErrorState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 48, color: context.palette.danger),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: context.palette.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
