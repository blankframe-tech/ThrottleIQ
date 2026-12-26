import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/services/app_modules.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../shared/widgets/editorial.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/i18n/numeric_locale.dart';

/// What the rider chose in [showEndRideSheet]. A `null` result from the sheet
/// means "keep riding" (button, scrim tap, or back gesture).
class EndRideChoice {
  /// Open the share screen after the ride is saved instead of the summary.
  final bool share;

  /// Cut the ride back to this moment (the bike stopped and the rider
  /// forgot to end it); null keeps the whole ride.
  final DateTime? endAt;
  const EndRideChoice({required this.share, this.endAt});
}

/// The end-ride confirmation, sized for a gloved thumb on a moving bike.
///
/// Replaced a stock `AlertDialog` whose Cancel and "Share ride" checkbox were
/// ~40 dp targets tucked beside each other (grill §3.1.1). Every
/// control here is full width and at least 56 dp tall, and ending the ride is
/// a 1.2 s press-and-hold rather than a tap, so a bump or a mis-aimed thumb
/// can't save a ride the rider meant to keep recording.
///
/// [stoppedAt] is when the bike stopped, if it has sat still long enough to
/// look forgotten: the sheet then offers, switched on, to end the ride there.
Future<EndRideChoice?> showEndRideSheet(BuildContext context,
    {DateTime? stoppedAt}) {
  return showModalBottomSheet<EndRideChoice>(
    context: context,
    backgroundColor: context.palette.surface,
    // Dragging the sheet would compete with the hold gesture's pointer; the
    // scrim tap and "Keep riding" are the ways out.
    enableDrag: false,
    showDragHandle: false,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius:
          BorderRadius.vertical(top: Radius.circular(context.shape.radiusXl)),
    ),
    builder: (_) => EndRideSheet(stoppedAt: stoppedAt),
  );
}

class EndRideSheet extends ConsumerStatefulWidget {
  const EndRideSheet({super.key, this.stoppedAt});

  final DateTime? stoppedAt;

  @override
  ConsumerState<EndRideSheet> createState() => _EndRideSheetState();
}

class _EndRideSheetState extends ConsumerState<EndRideSheet> {
  bool _share = false;
  bool _cut = true;

  /// The toggles' shared look: a full-width row, the switch only mirrors.
  Widget _toggleRow({
    required Key key,
    required IconData icon,
    required String label,
    String? detail,
    required bool value,
    required VoidCallback onTap,
  }) {
    return Material(
      color: context.palette.surfaceVariant,
      borderRadius: BorderRadius.circular(context.shape.radiusMd),
      child: MergeSemantics(
        child: Semantics(
          toggled: value,
          child: InkWell(
            key: key,
            borderRadius: BorderRadius.circular(context.shape.radiusMd),
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 56),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    Icon(icon, color: context.palette.textPrimary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(label,
                              style: TextStyle(
                                  fontSize: 16,
                                  color: context.palette.textPrimary)),
                          if (detail != null)
                            Text(detail,
                                style: TextStyle(
                                    fontSize: 13,
                                    color: context.palette.textSecondary)),
                        ],
                      ),
                    ),
                    // Excluded so the row's InkWell is the only target —
                    // the switch just mirrors state.
                    ExcludeSemantics(
                      child: IgnorePointer(
                        child: Switch(
                          value: value,
                          activeTrackColor: context.palette.primary,
                          onChanged: (_) {},
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final stoppedAt = widget.stoppedAt;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(context.l10n.endRideQuestion,
                style: display(context, 22, letterSpacing: 0)),
            const SizedBox(height: 4),
            Text(context.l10n.rideWillBeSaved,
                style: TextStyle(
                    fontSize: 15, color: context.palette.textSecondary)),
            const SizedBox(height: 16),
            // Sharing posts to the social feed, so it goes with social.
            if (ref.watch(appModulesProvider).social) ...[
              // Whole row is the target, not just the switch.
              _toggleRow(
                key: const Key('endRideShareToggle'),
                icon: Icons.ios_share,
                label: context.l10n.shareRideAfterSaving,
                value: _share,
                onTap: () => setState(() => _share = !_share),
              ),
              const SizedBox(height: 12),
            ],
            if (stoppedAt != null) ...[
              _toggleRow(
                key: const Key('endRideCutToggle'),
                icon: Icons.content_cut,
                label: context.l10n.endRideCutIdle(
                    DateFormat.jm(kNumericLocale).format(stoppedAt.toLocal())),
                detail: context.l10n.endRideCutIdleDetail(
                    DateTime.now().difference(stoppedAt).inMinutes),
                value: _cut,
                onTap: () => setState(() => _cut = !_cut),
              ),
              const SizedBox(height: 12),
            ],
            HoldToEndButton(
              onConfirmed: () => Navigator.of(context).pop(
                  EndRideChoice(share: _share, endAt: _cut ? stoppedAt : null)),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 56,
              child: OutlinedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(56)),
                child: Text(context.l10n.keepRiding),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Full-width 72 dp press-and-hold button. A ring around the stop icon fills
/// over [holdDuration] with a light haptic tick at each quarter; letting go
/// early unwinds it. Same pointer-level mechanics as `HoldToStartButton` —
/// see that widget for why this is a [Listener] rather than a
/// `GestureDetector`.
///
/// No haptic on completion: [onConfirmed] leads to
/// `RideRecordingNotifier.stopRide`, which fires `HapticService.rideStop()`.
class HoldToEndButton extends StatefulWidget {
  final VoidCallback onConfirmed;
  final Duration holdDuration;

  const HoldToEndButton({
    super.key,
    required this.onConfirmed,
    this.holdDuration = const Duration(milliseconds: 1200),
  });

  @override
  State<HoldToEndButton> createState() => _HoldToEndButtonState();
}

class _HoldToEndButtonState extends State<HoldToEndButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  bool _fired = false;
  int _lastTick = 0;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: widget.holdDuration,
      reverseDuration: widget.holdDuration * 0.4,
    )
      ..addListener(_onTick)
      ..addStatusListener(_onStatus);
  }

  void _onTick() {
    // Quarter ticks on the way up only; an unwinding ring stays quiet.
    if (_ctrl.status != AnimationStatus.forward) return;
    final quarter = (_ctrl.value * 4).floor();
    if (quarter > _lastTick && quarter < 4) {
      _lastTick = quarter;
      HapticFeedback.selectionClick();
    }
  }

  void _onStatus(AnimationStatus status) {
    if (status != AnimationStatus.completed || _fired) return;
    _fired = true;
    widget.onConfirmed();
  }

  void _press() {
    if (_fired) return;
    _lastTick = 0;
    _ctrl.forward();
  }

  void _release() {
    // The pointer-up still arrives after the widget is gone (the screen swapped
    // it out mid-hold), and reverse() on a disposed controller throws.
    if (!mounted || _ctrl.status == AnimationStatus.completed) return;
    // Unconditional: a release in the same frame as the press leaves the
    // value at 0 with the controller still running forward, and a
    // `value > 0` guard would let that quick tap complete the hold.
    _ctrl.reverse();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Same foreground the theme gives every filled button (white on light
    // skins, surface on dark ones, ink on Retro), so this reads as the old
    // End Ride button rather than a new color pairing.
    final fg = Theme.of(context)
            .elevatedButtonTheme
            .style
            ?.foregroundColor
            ?.resolve(const <WidgetState>{}) ??
        (Theme.of(context).brightness == Brightness.dark
            ? context.palette.surface
            : Colors.white);
    return Semantics(
      button: true,
      label: context.l10n.endRidePressHold,
      // A hold is invisible to TalkBack/VoiceOver; their double-tap confirms.
      onTap: _fired
          ? null
          : () {
              _fired = true;
              widget.onConfirmed();
            },
      child: Listener(
        key: const Key('holdToEndButton'),
        behavior: HitTestBehavior.opaque,
        onPointerDown: (_) => _press(),
        onPointerUp: (_) => _release(),
        onPointerCancel: (_) => _release(),
        child: AnimatedBuilder(
          animation: _ctrl,
          builder: (context, _) {
            final t = _ctrl.value;
            return Container(
              height: 72,
              decoration: BoxDecoration(
                color: context.palette.danger,
                borderRadius: BorderRadius.circular(context.shape.radiusMd),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 40,
                    height: 40,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircularProgressIndicator(
                          value: t,
                          strokeWidth: 4,
                          color: fg,
                          backgroundColor: fg.withValues(alpha: 0.3),
                        ),
                        Icon(Icons.stop_rounded, color: fg, size: 24),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Flexible(
                    child: ExcludeSemantics(
                      child: Text(
                        t > 0
                            ? context.l10n.keepHolding
                            : context.l10n.holdEndRide,
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: fg),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
