import 'dart:math' as math;

import '../../../../core/utils/parse_localized_number.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/error_reporter.dart';
import '../../../../shared/widgets/editorial.dart';
import '../../../garage/presentation/providers/garage_provider.dart';
import '../../domain/calculators/maintenance_forecast.dart';
import '../../domain/calculators/riding_conditions.dart';
import '../../domain/catalog/schedule_templates.dart';
import '../../domain/entities/maintenance_entity.dart';
import '../maintenance_l10n.dart';
import '../service_type_l10n.dart';
import '../providers/maintenance_provider.dart';
import '../widgets/forecast_text.dart';
import '../widgets/maintenance_format.dart';

/// Maintenance setup for one bike: which schedule it follows, how it's
/// ridden, and — the one question that matters most — when the oil was last
/// changed. Replaces the old "pick 8 checks" first-run cards, which counted
/// every item from 0 km and so lit a used bike up red on day one (§94.3).
class MaintenanceSetupScreen extends ConsumerStatefulWidget {
  final String bikeId;
  final bool firstTime;
  const MaintenanceSetupScreen(
      {super.key, required this.bikeId, this.firstTime = false});

  @override
  ConsumerState<MaintenanceSetupScreen> createState() =>
      _MaintenanceSetupScreenState();
}

class _MaintenanceSetupScreenState
    extends ConsumerState<MaintenanceSetupScreen> {
  ScheduleTemplate? _template;
  RidingProfile _riding = RidingProfile.normal;
  OilGrade? _grade;
  final _oilKmCtrl = TextEditingController();
  DateTime? _oilDate;
  bool _oilUnknown = false;
  bool _othersSame = false;
  bool _resetIntervals = false;
  bool _saving = false;
  bool _initialised = false;

  /// History answers; an item in neither is "don't know".
  final _done = <ServiceType, ({TextEditingController km, DateTime? date})>{};
  final _notFitted = <ServiceType>{};

  @override
  void dispose() {
    _oilKmCtrl.dispose();
    for (final d in _done.values) {
      d.km.dispose();
    }
    super.dispose();
  }

  void _initFrom() {
    if (_initialised) return;
    final bike = ref
        .read(garageProvider)
        .valueOrNull
        ?.where((b) => b.id == widget.bikeId)
        .firstOrNull;
    final profileAsync = ref.read(maintenanceProfileProvider(widget.bikeId));
    if (bike == null || !profileAsync.hasValue) return;
    final profile = profileAsync.value;
    _initialised = true;
    _template = profile?.onboardedAt != null
        ? profile!.template
        : suggestTemplate(brand: bike.brand, model: bike.model, cc: bike.cc);
    _riding = profile?.ridingProfile ?? RidingProfile.normal;
    _grade = profile?.oilGrade;
  }

  late final bool _imperial = ref.read(maintenanceImperialProvider);

  double? _typedKm(TextEditingController ctrl, String language, {double? min}) {
    final typed = parseLocalizedDistance(ctrl.text.trim(), language, min: min);
    return typed == null ? null : typedToKm(typed, _imperial);
  }

  Future<void> _save() async {
    final template = _template;
    if (template == null) return;
    setState(() => _saving = true);
    final language = context.l10n.localeName;
    final bike = ref
        .read(garageProvider)
        .valueOrNull
        ?.where((b) => b.id == widget.bikeId)
        .firstOrNull;
    final odo = bike?.currentOdometerKm ?? 0;
    var km = _oilUnknown ? null : _typedKm(_oilKmCtrl, language, min: 0);
    // An extra zero must not put the last change ahead of the bike. A bike
    // with no reading yet has nothing to compare with.
    if (km != null && bike?.odometerKm != null) {
      km = math.min(km, odo);
    }
    final date = _oilUnknown ? null : _oilDate;
    final othersSame = _othersSame && (km != null || date != null);
    final asked = _historyItems(template);
    final history = <ServiceType, ({double? km, DateTime? date})>{};
    for (final type in asked) {
      final answer = _done[type];
      if (answer == null) continue;
      final at = _typedKm(answer.km, language);
      // Nothing filled in means "just done": today, at this reading.
      final blank = at == null && answer.date == null;
      // A date alone can't place a check that has no time limit, so it counts
      // from today's reading.
      final dateOnly = at == null && template.scheduleFor(type).days == null;
      history[type] = (
        km: blank || dateOnly ? odo : at?.clamp(0, odo).toDouble(),
        date: blank ? DateTime.now() : answer.date,
      );
    }
    await ref
        .read(maintenanceProfileProvider(widget.bikeId).notifier)
        .completeSetup(MaintenanceSetupDraft(
          template: template,
          ridingProfile: _riding,
          oilGrade: _grade,
          lastOilKm: km,
          lastOilDate: date,
          othersAtSameService: othersSame,
          resetIntervals: _resetIntervals,
          history: history,
          notFitted: _notFitted.intersection(asked.toSet()),
        ));
    // Setup is the moment "we'll remind you when the oil is due" makes
    // sense, so the permission is asked here rather than at launch.
    try {
      await NotificationService.instance.requestPermissions();
    } catch (e, st) {
      reportNonFatal(e, st,
          reason: 'Maintenance setup: notification permission');
    }
    if (!mounted) return;
    // Pop back to where setup was opened from, so Back keeps working; go()
    // is only for a deep link with nothing beneath.
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/home/maintenance?bikeId=${widget.bikeId}');
    }
  }

  /// Wear items worth asking about: tracked, never logged, on a used bike.
  /// Empty when "everything else was done at that service" already answers.
  List<ServiceType> _historyItems(ScheduleTemplate template) {
    final bike = ref
        .read(garageProvider)
        .valueOrNull
        ?.where((b) => b.id == widget.bikeId)
        .firstOrNull;
    final odo = bike?.currentOdometerKm ?? 0;
    if (odo <= kNewBikeMaxKm || (_othersSame && !_oilUnknown)) return const [];
    final customized =
        ref.read(isMaintenanceCustomizedProvider(widget.bikeId)).valueOrNull ??
            false;
    final configs =
        ref.read(maintenanceConfigProvider(widget.bikeId)).valueOrNull ??
            const [];
    // A reset forgets hand-edited intervals only: on/off choices stay.
    final tracked = customized
        ? {
            for (final c in configs)
              if (c.isEnabled && !c.isCustom) c.serviceType,
          }
        : template.enabledByDefault.toSet();
    final logged = {
      for (final l
          in ref.read(maintenanceProvider(widget.bikeId)).valueOrNull ??
              const <MaintenanceEntity>[])
        l.serviceType,
    };
    return [
      for (final t in historyCheckTypes(odo))
        if (tracked.contains(t) && !logged.contains(t)) t,
    ];
  }

  Widget _historyRow(ServiceType type, double odometerKm) {
    final l10n = context.l10n;
    final answer = _done[type];
    final notFitted = _notFitted.contains(type);
    void choose({bool done = false, bool absent = false}) => setState(() {
          if (done) {
            _done[type] ??= (km: TextEditingController(), date: null);
          } else {
            _done.remove(type)?.km.dispose();
          }
          absent ? _notFitted.add(type) : _notFitted.remove(type);
        });
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        key: Key('history-${type.name}'),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(type.localizedLabel(l10n),
              style:
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          Wrap(
            spacing: 6,
            children: [
              ChoiceChip(
                label: Text(l10n.setupHistoryDone),
                selected: answer != null,
                onSelected: (_) => choose(done: true),
              ),
              ChoiceChip(
                label: Text(l10n.notSure),
                selected: answer == null && !notFitted,
                onSelected: (_) => choose(),
              ),
              ChoiceChip(
                label: Text(l10n.setupHistoryNotFitted),
                selected: notFitted,
                onSelected: (_) => choose(absent: true),
              ),
            ],
          ),
          if (answer != null) ...[
            TextField(
              controller: answer.km,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: l10n.odometerAtThatTime,
                hintText: inRiderUnit(odometerKm, _imperial).toStringAsFixed(0),
                suffixText: distanceUnitLabel(l10n, _imperial),
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              icon: const Icon(Icons.event, size: 18),
              label: Text(answer.date == null
                  ? l10n.pickDateOptional
                  : longDate(context, answer.date!)),
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now(),
                );
                if (picked != null && mounted) {
                  setState(() => _done[type] = (km: answer.km, date: picked));
                }
              },
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(maintenanceProfileProvider(widget.bikeId));
    ref.watch(maintenanceConfigProvider(widget.bikeId));
    ref.watch(maintenanceProvider(widget.bikeId));
    _initFrom();
    final l10n = context.l10n;
    final bike = ref
        .watch(garageProvider)
        .valueOrNull
        ?.where((b) => b.id == widget.bikeId)
        .firstOrNull;
    final customized =
        ref.watch(isMaintenanceCustomizedProvider(widget.bikeId)).valueOrNull ??
            false;
    final template = _template;
    final asked =
        template == null ? const <ServiceType>[] : _historyItems(template);

    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppBar(title: Text(l10n.setupTitle)),
      body: bike == null || template == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(AppDimensions.paddingMd),
              children: [
                Text(bike.displayName, style: display(context, 22)),
                Text(distLabelLong(bike.currentOdometerKm, _imperial),
                    style: TextStyle(color: context.palette.textSecondary)),
                const SizedBox(height: 20),

                // 1. Schedule
                EditorialLabel(l10n.setupScheduleLabel),
                const SizedBox(height: 8),
                EditorialCard(
                  radius: context.shape.radiusLg,
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(template.name,
                                style: display(context, 16, letterSpacing: 0)),
                          ),
                          EditorialPill(
                            scheduleSourceLabel(l10n, template),
                            tone: template.verified
                                ? PillTone.ok
                                : PillTone.neutral,
                          ),
                        ],
                      ),
                      if (template.source != null) ...[
                        const SizedBox(height: 6),
                        Text(template.source!,
                            style: TextStyle(
                                fontSize: 11.5,
                                color: context.palette.textSecondary)),
                      ],
                      if (template.freeServices.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          l10n.freeServicesSummary(
                              template.freeServices.length),
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                        for (var i = 0; i < template.freeServices.length; i++)
                          Text(
                            '${i + 1}. ${groupThousands(inRiderUnit(template.freeServices[i].minKm.toDouble(), _imperial))}–'
                            '${distLabelLong(template.freeServices[i].maxKm.toDouble(), _imperial)}'
                            '${template.freeServices[i].maxDays != null ? ' · ${l10n.daysShort(template.freeServices[i].maxDays!)}' : ''}',
                            style: TextStyle(
                                fontSize: 11.5,
                                color: context.palette.textSecondary),
                          ),
                      ],
                      const SizedBox(height: 4),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: TextButton(
                          onPressed: _pickTemplate,
                          child: Text(l10n.changeAction),
                        ),
                      ),
                    ],
                  ),
                ),
                if (customized) ...[
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    value: _resetIntervals,
                    onChanged: (v) => setState(() => _resetIntervals = v),
                    title: Text(l10n.setupResetIntervals,
                        style: const TextStyle(fontSize: 13)),
                    subtitle: Text(l10n.setupResetIntervalsHelper,
                        style: const TextStyle(fontSize: 11.5)),
                  ),
                ],
                const SizedBox(height: 20),

                // 2. Roads
                EditorialLabel(l10n.setupRoadsLabel),
                const SizedBox(height: 8),
                for (final p in RidingProfile.values)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _ChoiceCard(
                      selected: _riding == p,
                      title: ridingProfileLabel(p, l10n),
                      subtitle: p == RidingProfile.normal
                          ? l10n.ridingProfileNormalHelper
                          : l10n.ridingProfileSevereHelper,
                      onTap: () => setState(() => _riding = p),
                    ),
                  ),
                Text(l10n.setupTelemetryNote,
                    style: TextStyle(
                        fontSize: 11.5, color: context.palette.textTertiary)),
                const SizedBox(height: 20),

                // 3. Oil
                EditorialLabel(l10n.setupOilLabel),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final g in OilGrade.values)
                      ChoiceChip(
                        label: Text(oilGradeLabel(g, l10n)),
                        selected: _grade == g,
                        onSelected: (_) => setState(() => _grade = g),
                      ),
                    ChoiceChip(
                      label: Text(l10n.notSure),
                      selected: _grade == null,
                      onSelected: (_) => setState(() => _grade = null),
                    ),
                  ],
                ),
                if (_grade != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    l10n.oilGradeInterval(
                        groupThousands(
                            inRiderUnit(_grade!.schedule.km, _imperial)),
                        _grade!.schedule.days ?? 0,
                        distanceUnitLabel(l10n, _imperial)),
                    style: TextStyle(
                        fontSize: 11.5, color: context.palette.textSecondary),
                  ),
                ],
                const SizedBox(height: 14),
                Text(l10n.setupLastOilQuestion,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                if (!_oilUnknown) ...[
                  TextField(
                    key: const Key('setupOilKm'),
                    controller: _oilKmCtrl,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: l10n.odometerAtThatTime,
                      hintText: inRiderUnit(bike.currentOdometerKm, _imperial)
                          .toStringAsFixed(0),
                      suffixText: distanceUnitLabel(l10n, _imperial),
                    ),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.event, size: 18),
                    label: Text(_oilDate == null
                        ? l10n.pickDateOptional
                        : longDate(context, _oilDate!)),
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime.now(),
                      );
                      if (picked != null) setState(() => _oilDate = picked);
                    },
                  ),
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    value: _othersSame,
                    onChanged: (v) => setState(() => _othersSame = v),
                    title: Text(l10n.setupOthersSame,
                        style: const TextStyle(fontSize: 13)),
                  ),
                ],
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: _oilUnknown,
                  onChanged: (v) => setState(() => _oilUnknown = v ?? false),
                  title: Text(l10n.setupOilUnknown,
                      style: const TextStyle(fontSize: 13)),
                ),
                if (asked.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  EditorialLabel(l10n.setupHistoryLabel),
                  const SizedBox(height: 4),
                  Text(l10n.setupHistoryHelper,
                      style: TextStyle(
                          fontSize: 11.5,
                          color: context.palette.textSecondary)),
                  const SizedBox(height: 10),
                  for (final type in asked)
                    _historyRow(type, bike.currentOdometerKm),
                ],
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    key: const Key('setupSave'),
                    onPressed: _saving ? null : _save,
                    style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14)),
                    child: Text(l10n.setupSave,
                        style: const TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
    );
  }

  Future<void> _pickTemplate() async {
    final l10n = context.l10n;
    final picked = await showModalBottomSheet<ScheduleTemplate>(
      context: context,
      backgroundColor: context.palette.surface,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(l10n.setupScheduleLabel, style: display(ctx, 18)),
            ),
            for (final t in kScheduleTemplates)
              ListTile(
                title: Text(t.name),
                subtitle: Text(scheduleSourceLabel(l10n, t)),
                trailing: t.id == _template?.id
                    ? Icon(Icons.check, color: ctx.palette.primary)
                    : null,
                onTap: () => Navigator.of(ctx).pop(t),
              ),
          ],
        ),
      ),
    );
    if (picked != null) setState(() => _template = picked);
  }
}

class _ChoiceCard extends StatelessWidget {
  final bool selected;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  const _ChoiceCard({
    required this.selected,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return EditorialCard(
      radius: context.shape.radiusLg,
      padding: const EdgeInsets.all(12),
      borderColor: selected ? context.palette.primary : null,
      onTap: onTap,
      child: Row(
        children: [
          Icon(selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: selected
                  ? context.palette.primary
                  : context.palette.textTertiary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(subtitle,
                    style: TextStyle(
                        fontSize: 11.5, color: context.palette.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
