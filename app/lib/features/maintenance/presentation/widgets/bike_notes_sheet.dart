import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/services/currency.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/formatters/money.dart';
import '../../../../core/utils/parse_localized_number.dart';
import '../../../../shared/widgets/editorial.dart';
import '../../domain/entities/bike_note.dart';
import '../providers/bike_notes_provider.dart';
import 'maintenance_format.dart';

/// Every note and to-do on a bike: add, edit, tick, delete, with an optional
/// ৳ cost. Pass [editing] to open straight into that entry's form.
class BikeNotesSheet extends ConsumerStatefulWidget {
  final String bikeId;
  final BikeNote? editing;
  const BikeNotesSheet({super.key, required this.bikeId, this.editing});

  static Future<void> show(BuildContext context,
          {required String bikeId, BikeNote? editing}) =>
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: context.palette.surface,
        builder: (_) => BikeNotesSheet(bikeId: bikeId, editing: editing),
      );

  @override
  ConsumerState<BikeNotesSheet> createState() => _BikeNotesSheetState();
}

class _BikeNotesSheetState extends ConsumerState<BikeNotesSheet> {
  final _text = TextEditingController();
  final _cost = TextEditingController();
  bool _todo = false;
  bool _pinned = false;
  BikeNote? _editing;

  @override
  void initState() {
    super.initState();
    _edit(widget.editing);
  }

  @override
  void dispose() {
    _text.dispose();
    _cost.dispose();
    super.dispose();
  }

  void _edit(BikeNote? n) {
    _editing = n;
    _text.text = n?.text ?? '';
    _cost.text =
        n?.cost == null ? '' : moneyInput(n!.cost!, ref.read(currencyProvider));
    _todo = n?.isTodo ?? false;
    _pinned = n?.pinned ?? false;
  }

  Future<void> _submit() async {
    final text = _text.text.trim();
    if (text.isEmpty) return;
    final cost = parseLocalizedNumber(_cost.text, min: 0);
    final notifier = ref.read(bikeNotesProvider(widget.bikeId).notifier);
    final e = _editing;
    if (e == null) {
      await notifier.add(
          isTodo: _todo,
          text: text,
          cost: (cost != null && cost > 0) ? cost : null,
          pinned: _pinned);
    } else {
      await notifier.save(e.copyWith(
          text: text,
          isTodo: _todo,
          cost: (cost != null && cost > 0) ? cost : null,
          pinned: _pinned));
    }
    if (mounted) setState(() => _edit(null));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;
    final currency = ref.watch(currencyProvider);
    final notifier = ref.read(bikeNotesProvider(widget.bikeId).notifier);
    final notes =
        ref.watch(bikeNotesProvider(widget.bikeId)).valueOrNull ?? const [];
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
            16, 16, 16, 16 + MediaQuery.of(context).viewInsets.bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.bikeNotesTitle, style: display(context, 18)),
            const SizedBox(height: 12),
            Row(children: [
              ChoiceChip(
                label: Text(l10n.bikeNotesNote),
                selected: !_todo,
                onSelected: (_) => setState(() => _todo = false),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: Text(l10n.bikeNotesTodo),
                selected: _todo,
                onSelected: (_) => setState(() => _todo = true),
              ),
            ]),
            const SizedBox(height: 8),
            TextField(
              key: const Key('bikeNoteText'),
              controller: _text,
              maxLength: 500,
              minLines: 1,
              maxLines: 3,
              decoration: InputDecoration(hintText: l10n.bikeNotesTextHint),
            ),
            TextField(
              key: const Key('bikeNoteCost'),
              controller: _cost,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                  hintText: l10n.bikeNotesCostHint(currencySymbol(currency)),
                  prefixText: '${currencySymbol(currency)} '),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              title: Text(l10n.bikeNotesPin),
              value: _pinned,
              onChanged: (v) => setState(() => _pinned = v),
            ),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: FilledButton(
                key: const Key('bikeNoteSubmit'),
                onPressed: _submit,
                child: Text(
                    _editing == null ? l10n.bikeNotesAdd : l10n.bikeNotesSave),
              ),
            ),
            const Divider(),
            Flexible(
              child: notes.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Text(l10n.bikeNotesEmpty,
                          style: TextStyle(color: palette.textTertiary)),
                    )
                  : ListView(
                      shrinkWrap: true,
                      children: [
                        for (final n in notes)
                          ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            leading: n.isTodo
                                ? Checkbox(
                                    value: n.done,
                                    onChanged: (v) => notifier
                                        .save(n.copyWith(done: v ?? false)),
                                  )
                                : Icon(Icons.notes,
                                    size: 20, color: palette.textSecondary),
                            title: Text(n.text,
                                style: n.isTodo && n.done
                                    ? const TextStyle(
                                        decoration: TextDecoration.lineThrough)
                                    : null),
                            subtitle: n.cost == null
                                ? null
                                : Text(money(n.cost!, currency,
                                    taka: groupThousands)),
                            onTap: () => setState(() => _edit(n)),
                            trailing: IconButton(
                              tooltip: l10n.bikeNotesDelete,
                              icon: const Icon(Icons.delete_outline, size: 20),
                              onPressed: () {
                                if (_editing?.id == n.id) _edit(null);
                                notifier.delete(n.id);
                              },
                            ),
                          ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
