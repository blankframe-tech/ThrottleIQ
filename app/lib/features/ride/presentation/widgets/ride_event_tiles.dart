import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/theme/app_theme_context.dart';

/// The three event counts on the ride summary. Not MetricCard: three across a
/// 360 dp phone leaves no room for its icon beside the label.
class RideEventTiles extends StatelessWidget {
  const RideEventTiles({
    super.key,
    required this.hardBrakes,
    required this.rapidAccels,
    required this.highJerks,
  });

  final int hardBrakes;
  final int rapidAccels;
  final int highJerks;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    Widget tile(String title, int count, IconData icon, Color accent) =>
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(AppDimensions.paddingSm),
            decoration: BoxDecoration(
              color: palette.surface,
              borderRadius: BorderRadius.circular(context.shape.radiusLg),
              border: Border.all(color: palette.border),
              boxShadow: context.panelShadow,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(icon,
                        size: 18,
                        color: count > 0 ? accent : palette.textTertiary),
                    const SizedBox(height: 4),
                    Text(title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: palette.textSecondary, fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 8),
                Text('$count',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: palette.textPrimary)),
              ],
            ),
          ),
        );

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          tile(l10n.hardBrakesStatLabel, hardBrakes,
              Icons.warning_amber_rounded, palette.danger),
          const SizedBox(width: 8),
          tile(l10n.rapidAccelStatLabel, rapidAccels, Icons.bolt,
              palette.attention),
          const SizedBox(width: 8),
          tile(l10n.highJerkStatLabel, highJerks, Icons.vibration,
              palette.attention),
        ],
      ),
    );
  }
}
