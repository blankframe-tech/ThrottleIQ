import 'package:flutter/material.dart';
import '../../core/i18n/l10n_context.dart';
import '../../core/services/app_modules.dart';
import '../../core/services/module_offers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/app_theme_context.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Optional parts that can be re-enabled from a timed "turn more on" offer.
enum OfferPart { tracking, connect, forums, places }

/// Returns the parts currently turned off in [modules], in display order.
List<OfferPart> offOfferParts(AppModules modules) => [
      if (!modules.rideTracking) OfferPart.tracking,
      if (modules.community != CommunityMode.full) OfferPart.connect,
      if (modules.community == CommunityMode.off) OfferPart.forums,
      if (!modules.places) OfferPart.places,
    ];

/// Turns on [selected] parts in [current] without changing `simple` or
/// enabling auto-tracking.
AppModules applyOfferParts(AppModules current, Set<OfferPart> selected) {
  final nextCommunity = selected.contains(OfferPart.connect)
      ? CommunityMode.full
      : selected.contains(OfferPart.forums)
          ? CommunityMode.forumsOnly
          : current.community;
  return current.copyWith(
    community: nextCommunity,
    rideTracking: selected.contains(OfferPart.tracking)
        ? true
        : current.rideTracking,
    places: selected.contains(OfferPart.places) ? true : current.places,
  );
}

/// Timed "turn more on" dialog offering only the parts currently turned off.
///
/// Returns `(answer, selectedParts)` when a button is tapped, or `null` when
/// dismissed via back or tapping outside the barrier.
class ModuleOfferDialog extends ConsumerStatefulWidget {
  const ModuleOfferDialog({super.key, required this.second});

  final bool second;

  @override
  ConsumerState<ModuleOfferDialog> createState() => _ModuleOfferDialogState();
}

class _ModuleOfferDialogState extends ConsumerState<ModuleOfferDialog> {
  late final List<OfferPart> _parts;
  late final Set<OfferPart> _selected;

  @override
  void initState() {
    super.initState();
    _parts = offOfferParts(ref.read(appModulesProvider));
    _selected = Set<OfferPart>.of(_parts);
  }

  String _labelFor(BuildContext context, OfferPart part) {
    final l10n = context.l10n;
    return switch (part) {
      OfferPart.tracking => l10n.goalTracking,
      OfferPart.connect => l10n.goalConnect,
      OfferPart.forums => l10n.goalHelp,
      OfferPart.places => l10n.goalLocal,
    };
  }

  void _pop(OfferAnswer answer) {
    Navigator.of(context).pop((answer, Set<OfferPart>.from(_selected)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    final connectTicked = _selected.contains(OfferPart.connect);

    return AlertDialog(
      backgroundColor: palette.surface,
      title: Text(
        widget.second ? l10n.offerTitle2 : l10n.offerTitle1,
        style: TextStyle(
          color: palette.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.offerBody,
              style: TextStyle(
                color: palette.textSecondary,
                fontSize: 14,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 8),
            for (final part in _parts)
              CheckboxListTile(
                key: Key('offer_part_${part.name}'),
                dense: true,
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: palette.primary,
                checkColor: AppTheme.primaryButtonForeground(palette),
                value: (part == OfferPart.forums && connectTicked) ||
                    _selected.contains(part),
                onChanged: part == OfferPart.forums && connectTicked
                    ? null
                    : (v) => setState(() {
                          if (v == true) {
                            _selected.add(part);
                          } else {
                            _selected.remove(part);
                          }
                        }),
                title: Text(
                  _labelFor(context, part),
                  style: TextStyle(
                    fontSize: 14,
                    color: palette.textPrimary,
                  ),
                ),
              ),
          ],
        ),
      ),
      actions: [
        if (widget.second) ...[
          TextButton(
            key: const Key('offer_dont_ask'),
            onPressed: () => _pop(OfferAnswer.dontAskAgain),
            style: TextButton.styleFrom(foregroundColor: palette.textSecondary),
            child: Text(l10n.offerDontAskAgain),
          ),
          TextButton(
            key: const Key('offer_remind_week'),
            onPressed: () => _pop(OfferAnswer.remindWeek),
            style: TextButton.styleFrom(foregroundColor: palette.textSecondary),
            child: Text(l10n.offerRemindWeek),
          ),
        ] else
          TextButton(
            key: const Key('offer_not_now'),
            onPressed: () => _pop(OfferAnswer.notNow),
            style: TextButton.styleFrom(foregroundColor: palette.textSecondary),
            child: Text(l10n.offerNotNow),
          ),
        FilledButton(
          key: const Key('offer_turn_on'),
          onPressed: _selected.isEmpty ? null : () => _pop(OfferAnswer.turnOn),
          child: Text(l10n.offerTurnOn),
        ),
      ],
    );
  }
}
