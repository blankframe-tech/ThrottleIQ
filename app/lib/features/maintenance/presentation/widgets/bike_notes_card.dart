import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/services/currency.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/formatters/money.dart';
import '../../../../shared/widgets/editorial.dart';
import '../../domain/entities/bike_note.dart';
import '../providers/bike_notes_provider.dart';
import 'bike_notes_sheet.dart';
import 'maintenance_format.dart';

/// Pinned notes and open to-dos for one bike, with a way into the full list.
class BikeNotesCard extends ConsumerWidget {
  final String bikeId;
  const BikeNotesCard({super.key, required this.bikeId});

  /// Rows shown before "All notes" takes over.
  static const maxRows = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final notes = ref.watch(bikeNotesProvider(bikeId)).valueOrNull ?? const [];
    final shown = notes.where((n) => n.showOnCard).take(maxRows).toList();

    return Column(
      key: const Key('bikeNotesCard'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: EditorialLabel(l10n.bikeNotesTitle)),
            TextButton(
              onPressed: () => BikeNotesSheet.show(context, bikeId: bikeId),
              child:
                  Text(l10n.bikeNotesAll, style: const TextStyle(fontSize: 12)),
            ),
          ],
        ),
        if (shown.isEmpty)
          Text(l10n.bikeNotesCardEmpty,
              style:
                  TextStyle(fontSize: 12, color: context.palette.textTertiary))
        else
          EditorialCard(
            radius: context.shape.radiusLg,
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              children: [for (final n in shown) _Row(note: n, bikeId: bikeId)],
            ),
          ),
      ],
    );
  }
}

class _Row extends ConsumerWidget {
  final BikeNote note;
  final String bikeId;
  const _Row({required this.note, required this.bikeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = context.palette;
    return ListTile(
      dense: true,
      leading: note.isTodo
          ? Checkbox(
              value: note.done,
              onChanged: (v) => ref
                  .read(bikeNotesProvider(bikeId).notifier)
                  .save(note.copyWith(done: v ?? false)),
            )
          : Icon(note.pinned ? Icons.push_pin_outlined : Icons.notes,
              size: 20, color: palette.textSecondary),
      title: Text(note.text, maxLines: 2, overflow: TextOverflow.ellipsis),
      trailing: note.cost == null
          ? null
          : Text(
              money(note.cost!, ref.watch(currencyProvider),
                  taka: groupThousands),
              style:
                  const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
      onTap: () => BikeNotesSheet.show(context, bikeId: bikeId, editing: note),
    );
  }
}
