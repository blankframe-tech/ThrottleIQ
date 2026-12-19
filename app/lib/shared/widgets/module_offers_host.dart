import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/database/daos/ride_dao.dart';
import '../../core/i18n/l10n_context.dart';
import '../../core/services/app_modules.dart';
import '../../core/services/module_offers.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/ride/presentation/providers/ride_recording_provider.dart';
import 'module_offer_dialog.dart';

/// Wraps `AppShell`'s `Scaffold` to count app opens, push `/goals` once for
/// riders who have not completed the goal picker, and show timed "turn more on"
/// offers when due.
class ModuleOffersHost extends ConsumerStatefulWidget {
  const ModuleOffersHost({
    super.key,
    required this.child,
    this.countRides,
    this.now,
  });

  final Widget child;

  /// Defaults to [RideDao.countFinishedSince]; overridable in widget tests.
  final Future<int> Function(String uid, DateTime from)? countRides;

  /// Defaults to [DateTime.now]; overridable in widget tests.
  final DateTime Function()? now;

  // Shared by every host instance: the app shell rebuilds a few times during
  // sign-in, and each new host used to stack another /goals on top (#322).
  static bool _goalsPushedThisSession = false;

  @visibleForTesting
  static void resetSessionForTesting() => _goalsPushedThisSession = false;

  @override
  ConsumerState<ModuleOffersHost> createState() => _ModuleOffersHostState();
}

class _ModuleOffersHostState extends ConsumerState<ModuleOffersHost>
    with WidgetsBindingObserver {
  bool _busy = false;
  DateTime? _backgroundedAt;

  DateTime _now() => (widget.now ?? DateTime.now)();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(_onOpen()));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      _backgroundedAt ??= _now();
    } else if (state == AppLifecycleState.resumed) {
      final bg = _backgroundedAt;
      _backgroundedAt = null;
      if (bg != null && _now().difference(bg) >= kOpenGap) {
        unawaited(_onOpen());
      }
    }
  }

  Future<void> _onOpen() async {
    if (_busy || !mounted) return;
    _busy = true;
    try {
      // Wait for persisted modules to finish loading before checking `simple`
      // or `anyOff`.
      await ref.read(appModulesProvider.notifier).loaded.future;
      if (!mounted) return;

      final modules = ref.read(appModulesProvider);

      // Simple mode is a deliberate small app: never prompt, and mark stage 2
      // if the picker was never completed so offers stay off even later.
      if (modules.simple) {
        if (await ModuleOffersStore.goalsDoneAt() == null) {
          await ModuleOffersStore.markGoalsDone(_now());
          await ModuleOffersStore.writeAnswer(stage: 2);
        }
        return;
      }

      // Never interrupt an active ride recording.
      final recordingStatus = ref.read(rideRecordingProvider).status;
      if (recordingStatus != RecordingStatus.idle &&
          recordingStatus != RecordingStatus.completed) {
        return;
      }

      final state = await ModuleOffersStore.read();
      if (!mounted) return;
      final doneAt = state.goalsDoneAt;
      if (doneAt == null) {
        if (ModuleOffersHost._goalsPushedThisSession) return;
        ModuleOffersHost._goalsPushedThisSession = true;
        // Not awaited: /goals may leave with go(), which never completes
        // push(), and awaiting would keep _busy set for the session.
        unawaited(context.push('/goals'));
        return;
      }
      if (state.stage >= 2) return;

      final uid = ref.read(currentUserProvider)?.uid;
      if (uid == null) return;

      final opens = await ModuleOffersStore.incrementOpens();
      final counter = widget.countRides ?? RideDao().countFinishedSince;
      final rides = await counter(uid, doneAt);
      if (!mounted) return;

      final current = ref.read(appModulesProvider);
      final anyOff = !current.rideTracking ||
          !current.places ||
          current.community != CommunityMode.full;

      final due = offerDue(
        now: _now(),
        goalsDoneAt: doneAt,
        opens: opens,
        rides: rides,
        stage: state.stage,
        offer1AnsweredAt: state.offer1AnsweredAt,
        snoozeUntil: state.snoozeUntil,
        anyOff: anyOff,
      );

      switch (due) {
        case OfferDue.none:
          return;
        case OfferDue.finish:
          await ModuleOffersStore.writeAnswer(stage: 2);
          return;
        case OfferDue.first:
        case OfferDue.second:
          final second = due == OfferDue.second;
          final result = await showDialog<(OfferAnswer, Set<OfferPart>)>(
            context: context,
            builder: (_) => ModuleOfferDialog(second: second),
          );
          if (!mounted) return;
          final answer = result?.$1 ??
              (second ? OfferAnswer.remindWeek : OfferAnswer.notNow);
          final selected = result?.$2 ?? const <OfferPart>{};
          if (answer == OfferAnswer.turnOn && selected.isNotEmpty) {
            final next = applyOfferParts(
              ref.read(appModulesProvider),
              selected,
            );
            await ref.read(appModulesProvider.notifier).set(next);
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(context.l10n.modulesUpdatedSnack)),
              );
            }
          }
          final nextState = applyOfferAnswer(
            second: second,
            answer: answer,
            now: _now(),
            offer1AnsweredAt: state.offer1AnsweredAt,
          );
          await ModuleOffersStore.writeAnswer(
            stage: nextState.stage,
            offer1AnsweredAt: nextState.offer1AnsweredAt,
            snoozeUntil: nextState.snoozeUntil,
          );
      }
    } finally {
      _busy = false;
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
