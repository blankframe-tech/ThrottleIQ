import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/services/app_modules.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/firebase_error_mapper.dart';
import '../../../../shared/widgets/editorial.dart';
import '../../../garage/domain/entities/bike_entity.dart';
import '../../../garage/presentation/providers/garage_provider.dart';
import '../../../garage/presentation/widgets/bike_photo.dart';
import '../../../garage/presentation/widgets/bike_remove_dialogs.dart';
import '../../../forums/data/repositories/forum_repository.dart';
import '../../domain/calculators/maintenance_forecast.dart';
import '../../domain/entities/maintenance_entity.dart';
import '../providers/maintenance_provider.dart';
import '../widgets/bike_notes_card.dart';
import '../widgets/fuel_row.dart';
import '../widgets/maintenance_check_row.dart';
import '../widgets/maintenance_format.dart';
import '../widgets/maintenance_settings_section.dart' show exportServiceRecord;
import '../widgets/odometer_check_sheet.dart';
import '../widgets/odometer_sync_sheet.dart';
import '../widgets/precheck_sheet.dart';
import '../widgets/up_next_card.dart';

/// Maintenance, in one glance: what's next (with "Done it"), the checks that
/// need attention, and everything else collapsed. Costs, fuel, paperwork and
/// service history live one tap away on [MaintenanceRecordsScreen].
class MaintenanceScreen extends ConsumerStatefulWidget {
  final String? bikeId;

  /// Injected in tests to move the date past midnight.
  final DateTime Function() clock;
  const MaintenanceScreen({super.key, this.bikeId, this.clock = DateTime.now});

  @override
  ConsumerState<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends ConsumerState<MaintenanceScreen>
    with WidgetsBindingObserver {
  static const _comingUpDays = 60;
  String? _selectedBikeId;
  String? _odoCheckedBikeId;
  bool _showAllGood = false;
  bool _showUnknown = true;
  Timer? _midnightTimer;

  @override
  void initState() {
    super.initState();
    _selectedBikeId = widget.bikeId;
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _syncDay());
  }

  @override
  void dispose() {
    _midnightTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _syncDay();
  }

  void _syncDay() {
    if (!mounted) return;
    final now = widget.clock();
    final today = DateTime(now.year, now.month, now.day);
    final day = ref.read(maintenanceTodayProvider.notifier);
    if (day.state != today) day.state = today;
    _midnightTimer?.cancel();
    final nextMidnight = DateTime(now.year, now.month, now.day + 1);
    _midnightTimer = Timer(nextMidnight.difference(now), _syncDay);
  }

  @override
  void didUpdateWidget(MaintenanceScreen old) {
    super.didUpdateWidget(old);
    if (widget.bikeId != null && widget.bikeId != old.bikeId) {
      _selectedBikeId = widget.bikeId;
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(maintenanceTodayProvider); // rebuild day counts at midnight
    final bikes = ref.watch(garageProvider).valueOrNull ?? [];
    final openedId = _selectedBikeId ?? widget.bikeId;
    var found = openedId != null
        ? bikes.where((b) => b.id == openedId).firstOrNull
        : ref.watch(activeBikeProvider);
    // The garage list leaves hibernated bikes out, but their page still opens
    // here (#313): look the opened bike up among all bikes.
    if (found == null && openedId != null) {
      found = ref
          .watch(allBikesProvider)
          .valueOrNull
          ?.where((b) => b.id == openedId && !b.isArchived)
          .firstOrNull;
    }

    final activeBike = found;
    if (activeBike != null && _odoCheckedBikeId != activeBike.id) {
      _odoCheckedBikeId = activeBike.id;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        unawaited(OdometerCheckSheet.maybePrompt(
          context,
          ref,
          activeBike,
          clock: widget.clock,
        ));
      });
    }

    if (activeBike == null) {
      return Scaffold(
        backgroundColor: context.palette.background,
        appBar: AppBar(
          backgroundColor: context.palette.background,
          leading: context.canPop()
              ? IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new, size: 18),
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  onPressed: () => context.pop(),
                )
              : null,
        ),
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.two_wheeler,
                    size: 56, color: context.palette.textTertiary),
                const SizedBox(height: 16),
                Text(context.l10n.noActiveBike,
                    style: AppTypography.display(context, 20)),
                const SizedBox(height: 8),
                Text(
                  context.l10n.addMotorcycleGarageTrack,
                  style: TextStyle(
                      color: context.palette.textSecondary, fontSize: 13),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 48),
                  child: ElevatedButton(
                    key: const Key('maintenanceAddBike'),
                    onPressed: () => context.push('/home/profile/add'),
                    child: Text(context.l10n.addBike),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final imperial = ref.watch(maintenanceImperialProvider);
    final paused = activeBike.isHibernated;
    final profile =
        ref.watch(maintenanceProfileProvider(activeBike.id)).valueOrNull;
    final customized =
        ref.watch(isMaintenanceCustomizedProvider(activeBike.id)).valueOrNull ??
            true;
    final needsSetup = profile?.onboardedAt == null && !customized;

    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: _buildAppBar(bikes, activeBike, imperial),
      floatingActionButton: paused
          ? null
          : FloatingActionButton.extended(
              key: const Key('logVisitFab'),
              onPressed: () =>
                  context.push('/home/maintenance/add?bikeId=${activeBike.id}'),
              icon: const Icon(Icons.add, color: Colors.black),
              label: Text(
                context.l10n.logVisitTitle,
                style: const TextStyle(
                    fontWeight: FontWeight.w700, color: Colors.black),
              ),
              backgroundColor: context.palette.primary,
            ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppDimensions.paddingMd,
            8,
            AppDimensions.paddingMd,
            96, // clears the FAB
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(activeBike, imperial),
              const SizedBox(height: 12),
              if (paused)
                _PausedBanner()
              else ...[
                if (needsSetup) ...[
                  _SetupCard(bike: activeBike),
                  const SizedBox(height: 12),
                ],
                UpNextCard(bikeId: activeBike.id, imperial: imperial),
                const SizedBox(height: 18),
                _buildChecks(activeBike, imperial),
                const SizedBox(height: 18),
                PrecheckCard(bikeId: activeBike.id),
                const SizedBox(height: 10),
              ],
              FuelRow(bikeId: activeBike.id),
              const SizedBox(height: 10),
              BikeNotesCard(bikeId: activeBike.id),
              const SizedBox(height: 10),
              if (ref.watch(appModulesProvider).rideTracking) ...[
                _buildRidesLink(activeBike),
                const SizedBox(height: 10),
              ],
              _buildRecordsLink(activeBike),
            ],
          ),
        ),
      ),
    );
  }

  /// Compact bike header: photo, name, cc/year, and the odometer. One tap on
  /// the reading corrects it; it drives every due date below.
  Widget _buildHeader(BikeEntity bike, bool imperial) {
    final palette = context.palette;
    final meta = [
      if (bike.cc != null) '${bike.cc}cc',
      if (bike.year != null) '${bike.year}',
    ].join(' · ');
    return Row(
      key: const Key('maintenanceBikeHeader'),
      children: [
        BikePhoto(
          imagePath: bike.imagePath,
          width: 56,
          height: 56,
          iconSize: 28,
          borderRadius: BorderRadius.circular(context.shape.radiusMd),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(bike.displayName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.display(context, 18, letterSpacing: 0)),
              if (meta.isNotEmpty)
                Text(meta,
                    style:
                        TextStyle(fontSize: 12, color: palette.textSecondary)),
              InkWell(
                key: const Key('maintenanceManualOdometer'),
                onTap: () => OdometerSyncSheet.show(context, bike),
                borderRadius: BorderRadius.circular(context.shape.radiusMd),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.speed, size: 16, color: palette.textSecondary),
                      const SizedBox(width: 6),
                      Text(
                        distLabelLong(bike.currentOdometerKm, imperial),
                        style: context.typeSet.numeric(TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: palette.textPrimary,
                        )),
                      ),
                      const SizedBox(width: 6),
                      Icon(Icons.edit_outlined,
                          size: 14, color: palette.textTertiary),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRidesLink(BikeEntity bike) {
    final palette = context.palette;
    return EditorialCard(
      key: const Key('maintenanceRidesLink'),
      radius: context.shape.radiusLg,
      padding: const EdgeInsets.all(14),
      onTap: () => context.push('/home/profile/${bike.id}/rides'),
      child: Row(
        children: [
          Icon(Icons.route, color: palette.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(context.l10n.ridesOnThisBike,
                style: AppTypography.display(context, 15, letterSpacing: 0)),
          ),
          Icon(Icons.chevron_right, color: palette.textTertiary),
        ],
      ),
    );
  }

  Future<void> _openForum(BikeEntity bike) async {
    try {
      final forum = await ForumRepository()
          .getOrCreateForum(brand: bike.brand, model: bike.model);
      if (!mounted) return;
      context.push('/forums/${forum.id}');
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(context.l10n
                .couldNotOpenForum(mapFirestoreError(e, context.l10n)))),
      );
    }
  }

  Widget _buildRecordsLink(BikeEntity bike) {
    final palette = context.palette;
    return EditorialCard(
      key: const Key('maintenanceRecordsLink'),
      radius: context.shape.radiusLg,
      padding: const EdgeInsets.all(14),
      onTap: () => context.push('/home/maintenance/records?bikeId=${bike.id}'),
      child: Row(
        children: [
          Icon(Icons.history, color: palette.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(context.l10n.maintRecordsTitle,
                style: AppTypography.display(context, 15, letterSpacing: 0)),
          ),
          Icon(Icons.chevron_right, color: palette.textTertiary),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
      List<BikeEntity> bikes, BikeEntity activeBike, bool imperial) {
    final palette = context.palette;
    return AppBar(
      backgroundColor: palette.background,
      elevation: 0,
      centerTitle: false,
      leading: context.canPop()
          ? IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, size: 18),
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              onPressed: () => context.pop(),
            )
          : null,
      title: Text(
        context.l10n.maintenance.toUpperCase(),
        style: AppTypography.display(context, 16, weight: FontWeight.w700),
      ),
      actions: [
        if (bikes.length > 1) _buildBikeChip(bikes, activeBike),
        PopupMenuButton<String>(
          icon: Icon(Icons.more_vert, color: palette.textSecondary),
          tooltip: context.l10n.maintSettingsTitle,
          color: palette.surfaceVariant,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(context.shape.radiusMd),
            side: BorderSide(color: palette.border),
          ),
          onSelected: (action) {
            switch (action) {
              case 'export_pdf':
                exportServiceRecord(context, ref, activeBike);
                break;
              case 'calibrate_intervals':
                context.push('/home/maintenance/setup?bikeId=${activeBike.id}');
                break;
              case 'custom_checks':
                context.push(
                    '/home/maintenance/configure?bikeId=${activeBike.id}');
                break;
              case 'toggle_units':
                ref.read(maintenanceImperialProvider.notifier).set(!imperial);
                break;
              case 'edit_bike':
                context.push('/home/profile/${activeBike.id}/edit');
                break;
              case 'discuss':
                _openForum(activeBike);
                break;
              case 'hibernate':
                confirmHibernateBike(context, ref, activeBike);
                break;
              case 'wake':
                setBikeHibernated(context, ref, activeBike.id, false);
                break;
              case 'remove':
                confirmRemoveBike(context, ref, activeBike);
                break;
            }
          },
          itemBuilder: (ctx) => [
            _bikeMenuItem('export_pdf', Icons.picture_as_pdf_outlined,
                context.l10n.exportServiceRecord),
            _bikeMenuItem('calibrate_intervals', Icons.settings_outlined,
                context.l10n.maintScheduleTitle),
            _bikeMenuItem(
                'custom_checks', Icons.tune, context.l10n.maintCustomizeChecks),
            _bikeMenuItem('toggle_units', Icons.straighten,
                '${context.l10n.maintDistanceUnits}: ${imperial ? 'mi' : 'km'}'),
            _bikeMenuItem(
                'edit_bike', Icons.edit_outlined, context.l10n.editBike),
            if (ref.read(appModulesProvider).forums)
              _bikeMenuItem('discuss', Icons.forum_outlined,
                  context.l10n.discussThisBike),
            if (activeBike.isHibernated)
              _bikeMenuItem(
                  'wake', Icons.wb_sunny_outlined, context.l10n.wakeBike)
            else
              _bikeMenuItem('hibernate', Icons.bedtime_outlined,
                  context.l10n.hibernateBike),
            _bikeMenuItem(
                'remove', Icons.delete_outline, context.l10n.archiveDeleteBike,
                color: palette.danger),
          ],
        ),
      ],
    );
  }

  /// Ellipsised so a long Bangla label can't overflow the popup.
  PopupMenuItem<String> _bikeMenuItem(String value, IconData icon, String label,
      {Color? color}) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 10),
          Flexible(
            child: Text(label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w600, color: color)),
          ),
        ],
      ),
    );
  }

  Widget _buildBikeChip(List<BikeEntity> bikes, BikeEntity activeBike) {
    final palette = context.palette;
    return PopupMenuButton<String>(
      tooltip: context.l10n.switchBike,
      color: palette.surfaceVariant,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(context.shape.radiusMd),
        side: BorderSide(color: palette.border),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(
          boxShadow: context.panelShadow,
          color: palette.surface,
          borderRadius: BorderRadius.circular(context.shape.radiusFull),
          border: Border.all(color: palette.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: activeBike.colorValue != null
                    ? Color(activeBike.colorValue!)
                    : palette.primary,
              ),
            ),
            const SizedBox(width: 6),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 110),
              child: Text(
                activeBike.displayName.toUpperCase(),
                overflow: TextOverflow.ellipsis,
                style: context.typeSet.numeric(TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: palette.textPrimary,
                )),
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.arrow_drop_down, size: 16, color: palette.textSecondary),
          ],
        ),
      ),
      onSelected: (id) => setState(() => _selectedBikeId = id),
      itemBuilder: (ctx) => bikes
          .map((b) => PopupMenuItem<String>(
                value: b.id,
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: b.colorValue != null
                            ? Color(b.colorValue!)
                            : palette.primary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        b.displayName,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: b.id == activeBike.id
                              ? FontWeight.w700
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  ],
                ),
              ))
          .toList(),
    );
  }

  Widget _buildChecks(BikeEntity bike, bool imperial) {
    final l10n = context.l10n;
    final forecasts = ref.watch(maintenanceForecastProvider(bike.id));
    final issues =
        ref.watch(precheckIssuesProvider(bike.id)).valueOrNull ?? const [];
    final now = widget.clock();

    final attention = forecasts.where((f) => f.needsAttention).toList();
    final comingUp = forecasts
        .where((f) =>
            f.status == ReminderStatus.ok &&
            (f.daysUntilDue(now) ?? 9999) <= _comingUpDays)
        .toList();
    final comingKeys = comingUp.map((f) => f.key).toSet();
    final allGood = forecasts
        .where(
            (f) => f.status == ReminderStatus.ok && !comingKeys.contains(f.key))
        .toList();
    final unknown =
        forecasts.where((f) => f.status == ReminderStatus.unknown).toList();

    if (forecasts.isEmpty && issues.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Center(
          child: Text(
            l10n.noChecksTrackedYet,
            style: TextStyle(color: context.palette.textTertiary, fontSize: 13),
          ),
        ),
      );
    }

    Widget rows(List<CheckForecast> list) => Column(
          children: [
            for (var i = 0; i < list.length; i++) ...[
              if (i > 0) const SizedBox(height: 8),
              MaintenanceCheckRow(
                forecast: list[i],
                imperial: imperial,
                bikeId: bike.id,
              ),
            ],
          ],
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (attention.isNotEmpty || issues.isNotEmpty) ...[
          _GroupHeader(
            label: l10n.groupNeedsAttention(attention.length + issues.length),
            color: context.palette.danger,
          ),
          for (final issue in issues) ...[
            PrecheckIssueRow(issue: issue),
            const SizedBox(height: 8),
          ],
          rows(attention),
          const SizedBox(height: 18),
        ],
        if (comingUp.isNotEmpty) ...[
          _GroupHeader(label: l10n.groupComingUp(comingUp.length)),
          rows(comingUp),
          const SizedBox(height: 18),
        ],
        if (unknown.isNotEmpty) ...[
          _GroupHeader(
            label: l10n.groupUnknown(unknown.length),
            expanded: _showUnknown,
            onTap: () => setState(() => _showUnknown = !_showUnknown),
          ),
          if (_showUnknown) rows(unknown),
          const SizedBox(height: 18),
        ],
        if (allGood.isNotEmpty) ...[
          _GroupHeader(
            label: l10n.groupAllGood(allGood.length),
            color: context.palette.success,
            expanded: _showAllGood,
            onTap: () => setState(() => _showAllGood = !_showAllGood),
          ),
          if (_showAllGood) rows(allGood),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _GroupHeader extends StatelessWidget {
  final String label;
  final Color? color;
  final bool? expanded;
  final VoidCallback? onTap;
  const _GroupHeader(
      {required this.label, this.color, this.expanded, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8, top: 2),
        child: Row(
          children: [
            Flexible(child: EditorialLabel(label, color: color)),
            const Spacer(),
            if (expanded != null)
              Icon(expanded! ? Icons.expand_less : Icons.expand_more,
                  size: 18, color: context.palette.textTertiary),
          ],
        ),
      ),
    );
  }
}

/// Shown until the bike has been through setup: one question (when was the
/// oil last changed?) turns every guessed due date into a real one.
class _SetupCard extends StatelessWidget {
  final BikeEntity bike;
  const _SetupCard({required this.bike});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return EditorialCard(
      key: const Key('maintenanceSetupCard'),
      radius: context.shape.radiusLg,
      padding: const EdgeInsets.all(14),
      borderColor: context.palette.primary,
      onTap: () => context
          .push('/home/maintenance/setup?bikeId=${bike.id}&firstTime=true'),
      child: Row(
        children: [
          Icon(Icons.auto_fix_high, color: context.palette.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.setupCardTitle,
                    style:
                        AppTypography.display(context, 16, letterSpacing: 0)),
                const SizedBox(height: 2),
                Text(
                  l10n.setupCardBody,
                  style: TextStyle(
                      fontSize: 12, color: context.palette.textSecondary),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: context.palette.textTertiary),
        ],
      ),
    );
  }
}

/// A hibernated bike (#304) has no due dates and no reminders; this stands in
/// for the checks.
class _PausedBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return EditorialCard(
      key: const Key('maintenancePausedBanner'),
      radius: context.shape.radiusLg,
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Icon(Icons.bedtime_outlined, color: context.palette.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(context.l10n.hibernatedRemindersPausedLong,
                style: TextStyle(
                    fontSize: 14, color: context.palette.textSecondary)),
          ),
        ],
      ),
    );
  }
}
