import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../data/bike_archive_service.dart';
import '../../domain/entities/bike_entity.dart';
import '../providers/garage_provider.dart';

String _formatDate(DateTime dt) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec'
  ];
  return '${dt.day} ${months[dt.month - 1]} ${dt.year}';
}

// Pops with a result rather than popping-then-navigating inline: a
// Navigator.pop immediately followed by a context.go/push in the same
// synchronous callback races the dialog's imperative route removal
// against go_router's declarative page-list update on the same
// Navigator, which can produce two pages computing the same key —
// Flutter's Navigator._updatePages assertion
// "'!keyReservation.contains(key)': is not true." Awaiting the dialog's
// own Future and navigating only after it fully resolves (mirroring
// active_ride_screen.dart's stop-ride confirm, already safe) guarantees
// the dialog's route is completely gone before anything else touches
// the Navigator.
//
// Archive is the primary choice (grill §2.1.1): the only option this
// dialog used to offer was a delete that took every ride on the bike with
// it, which is rarely what "I sold this bike" means.
Future<void> confirmRemoveBike(
    BuildContext context, WidgetRef ref, BikeEntity bike) async {
  final cleanup = await showDialog<ArchiveCleanup>(
    context: context,
    builder: (_) => ArchiveBikeDialog(bike: bike),
  );
  if (cleanup == null || !context.mounted) return;

  // Archiving rebuilds the page under us (bike detail swaps to its archived
  // view), disposing this context and ref: the rest runs on the app's own.
  final container = ProviderScope.containerOf(context);
  final rootContext = Navigator.of(context, rootNavigator: true).context;
  final router = GoRouter.of(context);

  try {
    await container
        .read(garageProvider.notifier)
        .archiveBike(bike, cleanup: cleanup);
  } catch (e) {
    if (!rootContext.mounted) return;
    ScaffoldMessenger.of(rootContext).showSnackBar(
      SnackBar(
          content: Text(cleanup.sharedRides
              ? rootContext.l10n.couldNotArchiveSharedRides
              : rootContext.l10n.couldNotArchiveThis(e))),
    );
    return;
  }
  if (!rootContext.mounted) return;

  final deleteNow = await showDialog<bool>(
    context: rootContext,
    builder: (dialogContext) => ArchivedNoticeDialog(
      bike: bike,
      purgeDate: _formatDate(DateTime.now().add(kArchiveRetention)),
      onExport: () => _exportBike(dialogContext, container, bike),
    ),
  );
  if (!rootContext.mounted) return;
  if (deleteNow == true) {
    await _deleteBikeNow(rootContext, container, router, bike);
    return;
  }
  router.go('/home/profile');
}

/// Permanently deletes an (archived) bike after the type-the-name check.
Future<void> deleteBikeNow(
        BuildContext context, WidgetRef ref, BikeEntity bike) =>
    _deleteBikeNow(context, ProviderScope.containerOf(context),
        GoRouter.of(context), bike);

Future<void> _deleteBikeNow(BuildContext context, ProviderContainer container,
    GoRouter router, BikeEntity bike) async {
  final typed = await showDialog<bool>(
    context: context,
    builder: (_) => TypeToDeleteBikeDialog(bike: bike),
  );
  if (typed != true || !context.mounted) return;

  // Awaited, and errors surfaced: see BikeDao.delete for the deadlock that
  // used to make this fail silently.
  try {
    await container.read(garageProvider.notifier).deleteArchivedNow(bike);
    router.go('/home/profile');
  } catch (e) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.couldNotDeleteThis(e))),
    );
  }
}

Future<void> exportBike(BuildContext context, WidgetRef ref, BikeEntity bike) =>
    _exportBike(context, ProviderScope.containerOf(context), bike);

Future<void> _exportBike(
    BuildContext context, ProviderContainer container, BikeEntity bike) async {
  try {
    await container.read(bikeArchiveServiceProvider).shareExport(bike);
  } catch (e) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.couldNotExportBike(e))),
    );
  }
}

Future<void> confirmHibernateBike(
    BuildContext context, WidgetRef ref, BikeEntity bike) async {
  final l10n = context.l10n;
  final ok = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.hibernateBikeTitle(bike.displayName)),
      content: Text(l10n.hibernateBikeBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: Text(l10n.cancelAction),
        ),
        FilledButton(
          key: const Key('bike-hibernate-confirm'),
          onPressed: () => Navigator.pop(dialogContext, true),
          child: Text(l10n.hibernateBike),
        ),
      ],
    ),
  );
  if (ok == true && context.mounted) {
    await setBikeHibernated(context, ref, bike.id, true);
  }
}

Future<void> setBikeHibernated(
    BuildContext context, WidgetRef ref, String bikeId, bool hibernated) async {
  final notifier = ref.read(garageProvider.notifier);
  try {
    await (hibernated
        ? notifier.hibernateBike(bikeId)
        : notifier.wakeBike(bikeId));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(hibernated
            ? context.l10n.bikeHibernatedSnack
            : context.l10n.bikeBackGarage)));
  } catch (e) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.couldNotSaveChanges(e))));
  }
}

Future<void> unarchiveBikeWithSnack(
    BuildContext context, WidgetRef ref, String bikeId) async {
  try {
    await ref.read(garageProvider.notifier).unarchiveBike(bikeId);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.bikeBackGarage)),
    );
  } catch (e) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.couldNotUnarchiveThis(e))),
    );
  }
}

/// First step of removing a bike. Archiving is the default and keeps
/// everything; each checkbox adds something to delete along with it. Pops an
/// [ArchiveCleanup], or null on cancel.
class ArchiveBikeDialog extends StatefulWidget {
  final BikeEntity bike;
  const ArchiveBikeDialog({super.key, required this.bike});

  @override
  State<ArchiveBikeDialog> createState() => _ArchiveBikeDialogState();
}

class _ArchiveBikeDialogState extends State<ArchiveBikeDialog> {
  bool _sharedRides = false;
  bool _miles = false;
  bool _serviceLogs = false;
  bool _fuelLogs = false;
  bool _photos = false;

  Widget _option(String key, String title, String hint, bool value,
      ValueChanged<bool> onChanged) {
    return CheckboxListTile(
      key: Key(key),
      contentPadding: EdgeInsets.zero,
      dense: true,
      controlAffinity: ListTileControlAffinity.leading,
      value: value,
      onChanged: (v) => onChanged(v ?? false),
      title: Text(title, style: TextStyle(color: context.palette.textPrimary)),
      subtitle: Text(hint,
          style: TextStyle(fontSize: 12, color: context.palette.textSecondary)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      backgroundColor: context.palette.surface,
      title: Text(l10n.removeBikeQuestion(widget.bike.displayName),
          style: TextStyle(color: context.palette.textPrimary)),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.archivingHidesThisBike,
                style: TextStyle(color: context.palette.textSecondary)),
            const SizedBox(height: 12),
            Text(l10n.archiveAlsoDelete,
                style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: context.palette.textPrimary)),
            _option(
                'archive-opt-shared',
                l10n.archiveOptSharedRides,
                l10n.archiveOptSharedRidesHint,
                _sharedRides,
                (v) => setState(() => _sharedRides = v)),
            _option(
                'archive-opt-miles',
                l10n.archiveOptMiles,
                l10n.archiveOptMilesHint,
                _miles,
                (v) => setState(() => _miles = v)),
            _option(
                'archive-opt-logs',
                l10n.archiveOptServiceLogs,
                l10n.archiveOptServiceLogsHint,
                _serviceLogs,
                (v) => setState(() => _serviceLogs = v)),
            _option(
                'archive-opt-fuel',
                l10n.archiveOptFuelLogs,
                l10n.archiveOptFuelLogsHint,
                _fuelLogs,
                (v) => setState(() => _fuelLogs = v)),
            _option(
                'archive-opt-photos',
                l10n.archiveOptPhotos,
                l10n.archiveOptPhotosHint,
                _photos,
                (v) => setState(() => _photos = v)),
          ],
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancelAction)),
        FilledButton(
          key: const Key('bike-archive'),
          onPressed: () => Navigator.pop(
            context,
            ArchiveCleanup(
              sharedRides: _sharedRides,
              miles: _miles,
              serviceLogs: _serviceLogs,
              fuelLogs: _fuelLogs,
              photos: _photos,
            ),
          ),
          child: Text(l10n.archiveBikeConfirm),
        ),
      ],
    );
  }
}

/// Shown right after archiving: when the bike will be permanently deleted,
/// with a way to keep a copy of its data or delete it right away. Pops true
/// for "Delete now".
class ArchivedNoticeDialog extends StatelessWidget {
  final BikeEntity bike;
  final String purgeDate;
  final Future<void> Function() onExport;
  const ArchivedNoticeDialog({
    super.key,
    required this.bike,
    required this.purgeDate,
    required this.onExport,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      backgroundColor: context.palette.surface,
      title: Text(l10n.bikeArchivedTitle,
          style: TextStyle(color: context.palette.textPrimary)),
      content: Text(l10n.bikeArchivedBody(bike.displayName, purgeDate),
          style: TextStyle(color: context.palette.textSecondary)),
      actionsOverflowDirection: VerticalDirection.up,
      actions: [
        TextButton(
          key: const Key('bike-archived-delete-now'),
          onPressed: () => Navigator.pop(context, true),
          child: Text(l10n.deleteNowAction,
              style: TextStyle(color: context.palette.danger)),
        ),
        TextButton(
          key: const Key('bike-archived-download'),
          onPressed: onExport,
          child: Text(l10n.downloadLocalCopy),
        ),
        FilledButton(
          key: const Key('bike-archived-ok'),
          onPressed: () => Navigator.pop(context, false),
          child: Text(l10n.done),
        ),
      ],
    );
  }
}

/// Second step of the destructive path: the rider types the bike's name
/// before "Delete" enables. Deleting takes every ride on the bike with it,
/// here and in the cloud, and there is no undo.
class TypeToDeleteBikeDialog extends StatefulWidget {
  final BikeEntity bike;
  const TypeToDeleteBikeDialog({super.key, required this.bike});

  /// What the rider has to type: brand and model, without the year, so the
  /// check is about intent rather than punctuation.
  static String confirmationText(BikeEntity bike) =>
      '${bike.brand} ${bike.model}'.trim();

  @override
  State<TypeToDeleteBikeDialog> createState() => _TypeToDeleteBikeDialogState();
}

class _TypeToDeleteBikeDialogState extends State<TypeToDeleteBikeDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _matches =>
      _controller.text.trim().toLowerCase() ==
      TypeToDeleteBikeDialog.confirmationText(widget.bike).toLowerCase();

  @override
  Widget build(BuildContext context) {
    final expected = TypeToDeleteBikeDialog.confirmationText(widget.bike);
    final rides = widget.bike.rideCount;
    return AlertDialog(
      backgroundColor: context.palette.surface,
      title: Text(context.l10n.deleteBikeQuestion,
          style: TextStyle(color: context.palette.textPrimary)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.deleteBikeConfirmBody(rides, expected),
              style: TextStyle(color: context.palette.textSecondary)),
          const SizedBox(height: 12),
          TextField(
            key: const Key('bike-delete-confirm-field'),
            controller: _controller,
            autofocus: true,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(hintText: expected),
          ),
        ],
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.cancelAction)),
        TextButton(
          key: const Key('bike-delete-confirm'),
          onPressed: _matches ? () => Navigator.pop(context, true) : null,
          child: Text(context.l10n.delete,
              style: TextStyle(
                  color: _matches
                      ? context.palette.danger
                      : context.palette.textTertiary)),
        ),
      ],
    );
  }
}
