import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/formatters/speed_formatter.dart';
import '../../domain/calculators/cornering_estimator.dart';
import '../../../maintenance/presentation/providers/maintenance_provider.dart'
    show maintenanceImperialProvider;

/// Play/pause and a scrubber that walk [position] through a finished ride's
/// local track points; the summary map draws a marker at that index.
///
/// Lean and G, when given, are replayed estimates (see ride_analysis.dart).
class RideReplayControls extends ConsumerStatefulWidget {
  /// One entry per track point, m/s.
  final List<double> speedsMs;

  /// Index of the replayed point; null until the rider starts a replay.
  final ValueNotifier<int?> position;

  /// Parallel to [speedsMs], or empty.
  final List<CorneringReading?> readings;

  const RideReplayControls({
    super.key,
    required this.speedsMs,
    required this.position,
    this.readings = const [],
  });

  /// A whole replay takes about this long, whatever the track length.
  static const replayDuration = Duration(seconds: 20);
  static const tick = Duration(milliseconds: 50);

  @override
  ConsumerState<RideReplayControls> createState() => _RideReplayControlsState();
}

class _RideReplayControlsState extends ConsumerState<RideReplayControls> {
  Timer? _timer;

  int get _last => widget.speedsMs.length - 1;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _play() {
    final start = widget.position.value;
    if (start == null || start >= _last) widget.position.value = 0;
    final ticks = RideReplayControls.replayDuration.inMilliseconds ~/
        RideReplayControls.tick.inMilliseconds;
    final step = (_last / ticks).ceil().clamp(1, _last);
    _timer = Timer.periodic(RideReplayControls.tick, (_) {
      final next = (widget.position.value ?? 0) + step;
      if (next >= _last) {
        widget.position.value = _last;
        _pause();
      } else {
        widget.position.value = next;
      }
    });
    setState(() {});
  }

  void _pause() {
    _timer?.cancel();
    _timer = null;
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final playing = _timer != null;
    final l10n = context.l10n;
    final imperial = ref.watch(maintenanceImperialProvider);
    return ValueListenableBuilder<int?>(
      valueListenable: widget.position,
      builder: (context, index, _) {
        final i = (index ?? 0).clamp(0, _last);
        final reading = i < widget.readings.length ? widget.readings[i] : null;
        final row = Row(
          children: [
            IconButton(
              key: const Key('ride_replay_play_pause'),
              tooltip: playing ? l10n.rideReplayPause : l10n.rideReplayPlay,
              color: context.palette.primary,
              icon: Icon(playing ? Icons.pause : Icons.play_arrow),
              onPressed: playing ? _pause : _play,
            ),
            Expanded(
              child: Slider(
                key: const Key('ride_replay_scrubber'),
                value: i.toDouble(),
                max: _last.toDouble(),
                semanticFormatterCallback: (_) => SpeedFormatter.fromMs(
                    widget.speedsMs[i],
                    imperial: imperial),
                onChanged: (v) {
                  _pause();
                  widget.position.value = v.round();
                },
              ),
            ),
            SizedBox(
              width: 72,
              child: Text(
                SpeedFormatter.fromMs(widget.speedsMs[i], imperial: imperial),
                textAlign: TextAlign.end,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: context.palette.textPrimary,
                ),
              ),
            ),
          ],
        );
        if (reading == null || index == null) return row;
        final side =
            reading.leanDeg < 0 ? l10n.leanLeftShort : l10n.leanRightShort;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            row,
            Text(
              l10n.replayLeanAndG(
                reading.leanDeg.abs().round().toString(),
                side,
                reading.lateralG.abs().toStringAsFixed(2),
              ),
              style:
                  TextStyle(fontSize: 12, color: context.palette.textSecondary),
            ),
          ],
        );
      },
    );
  }
}
