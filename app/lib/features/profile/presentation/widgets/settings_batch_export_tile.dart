import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/cloud/export_service.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/parse_localized_number.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../garage/presentation/providers/garage_provider.dart';
import 'settings_link_tile.dart';

/// Settings row → sheet that exports many rides at once (bike, date range,
/// km range) as one GPX + one JSON, via [ExportService.exportRidesBatch].
class SettingsBatchExportTile extends StatelessWidget {
  const SettingsBatchExportTile({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SettingsLinkTile(
      inkKey: const Key('settings_batch_export'),
      icon: Icons.file_download_outlined,
      title: l10n.batchExportTitle,
      subtitle: l10n.batchExportSubtitle,
      onTap: () => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: context.palette.surface,
        builder: (_) => const BatchExportSheet(),
      ),
    );
  }
}

class BatchExportSheet extends ConsumerStatefulWidget {
  const BatchExportSheet({super.key});

  @override
  ConsumerState<BatchExportSheet> createState() => _BatchExportSheetState();
}

class _BatchExportSheetState extends ConsumerState<BatchExportSheet> {
  String? _bikeId;
  DateTimeRange? _range;
  final _minKm = TextEditingController();
  final _maxKm = TextEditingController();
  bool _busy = false;

  /// Shown in the sheet: a snackbar would sit underneath it.
  String? _message;

  @override
  void dispose() {
    _minKm.dispose();
    _maxKm.dispose();
    super.dispose();
  }

  Future<void> _pickRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: now,
      initialDateRange: _range,
    );
    if (picked != null) setState(() => _range = picked);
  }

  Future<void> _export() async {
    final l10n = AppLocalizations.of(context);
    final uid = ref.read(currentUserProvider)?.uid;
    if (uid == null) return;
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      final files = await ref.read(exportServiceProvider).exportRidesBatch(
            userId: uid,
            bikeId: _bikeId,
            from: _range?.start,
            // The picker's end is midnight of the last day; include that day.
            to: _range?.end.add(const Duration(days: 1)),
            minKm: parseLocalizedDistance(_minKm.text, l10n.localeName),
            maxKm: parseLocalizedDistance(_maxKm.text, l10n.localeName),
          );
      if (files.isEmpty) {
        if (mounted) setState(() => _message = l10n.batchExportNoRides);
        return;
      }
      await Share.shareXFiles([for (final f in files) XFile(f.path)],
          subject: l10n.rideExportShareSubject);
    } catch (e) {
      debugPrint('[BatchExport] failed: $e');
      if (mounted) setState(() => _message = l10n.exportFailedMessage);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final loc = MaterialLocalizations.of(context);
    final bikes = ref.watch(allBikesProvider).valueOrNull ?? const [];
    const kmKeyboard = TextInputType.numberWithOptions(decimal: true);

    return Padding(
      padding: EdgeInsets.fromLTRB(
          20, 20, 20, 20 + MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.batchExportTitle,
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          DropdownButtonFormField<String?>(
            key: const Key('batch_export_bike'),
            initialValue: _bikeId,
            isExpanded: true,
            items: [
              DropdownMenuItem(
                  value: null, child: Text(l10n.batchExportAllBikes)),
              for (final b in bikes)
                DropdownMenuItem(value: b.id, child: Text(b.displayName)),
            ],
            onChanged: (v) => setState(() => _bikeId = v),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  key: const Key('batch_export_dates'),
                  onPressed: _pickRange,
                  icon: const Icon(Icons.date_range),
                  label: Text(_range == null
                      ? l10n.batchExportAnyDate
                      : '${loc.formatMediumDate(_range!.start)} – '
                          '${loc.formatMediumDate(_range!.end)}'),
                ),
              ),
              if (_range != null)
                IconButton(
                  tooltip: l10n.batchExportAnyDate,
                  icon: const Icon(Icons.close),
                  onPressed: () => setState(() => _range = null),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  key: const Key('batch_export_min_km'),
                  controller: _minKm,
                  keyboardType: kmKeyboard,
                  decoration: InputDecoration(labelText: l10n.batchExportMinKm),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  key: const Key('batch_export_max_km'),
                  controller: _maxKm,
                  keyboardType: kmKeyboard,
                  decoration: InputDecoration(labelText: l10n.batchExportMaxKm),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (_message != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(_message!,
                  style: TextStyle(color: context.palette.danger)),
            ),
          FilledButton.icon(
            key: const Key('batch_export_go'),
            onPressed: _busy ? null : _export,
            icon: _busy
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.ios_share_rounded),
            label: Text(l10n.batchExportAction),
            style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
          ),
        ],
      ),
    );
  }
}
