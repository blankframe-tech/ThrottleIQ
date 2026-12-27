import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../shared/widgets/editorial.dart';
import '../../../garage/presentation/providers/garage_provider.dart';
import 'package:uuid/uuid.dart';
import '../../domain/catalog/schedule_templates.dart';
import '../../domain/entities/maintenance_entity.dart';
import '../maintenance_l10n.dart';
import '../providers/maintenance_provider.dart';
import '../widgets/maintenance_format.dart';
import '../widgets/edit_maintenance_check_sheet.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/utils/parse_localized_number.dart';
import '../service_type_l10n.dart';

class MaintenanceConfigScreen extends ConsumerStatefulWidget {
  final String bikeId;
  final bool isFirstTime;

  const MaintenanceConfigScreen({
    super.key,
    required this.bikeId,
    this.isFirstTime = false,
  });

  @override
  ConsumerState<MaintenanceConfigScreen> createState() =>
      _MaintenanceConfigScreenState();
}

class _MaintenanceConfigScreenState
    extends ConsumerState<MaintenanceConfigScreen> {
  List<MaintenanceConfigEntity>? _items;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _initItems());
  }

  void _initItems() {
    final configs =
        ref.read(maintenanceConfigProvider(widget.bikeId)).valueOrNull;
    if (configs == null) {
      // Still loading: try again next frame.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _initItems();
      });
      return;
    }
    setState(() => _items = configs.map((c) => c.copyWith()).toList());
  }

  void _toggleItem(String key) {
    if (_items == null) return;
    setState(() {
      _items = _items!.map((item) {
        if (item.key == key) {
          return item.copyWith(isEnabled: !item.isEnabled);
        }
        return item;
      }).toList();
    });
  }

  /// The bike's schedule template's default set.
  void _selectRecommended() {
    if (_items == null) return;
    final bike = ref
        .read(garageProvider)
        .valueOrNull
        ?.where((b) => b.id == widget.bikeId)
        .firstOrNull;
    final template = ref
            .read(maintenanceProfileProvider(widget.bikeId))
            .valueOrNull
            ?.template ??
        (bike == null
            ? templateById(null)
            : suggestTemplate(
                brand: bike.brand, model: bike.model, cc: bike.cc));
    setState(() {
      _items = _items!.map((item) {
        if (item.isCustom) return item;
        return item.copyWith(
            isEnabled: template.enabledByDefault.contains(item.serviceType));
      }).toList();
    });
  }

  Future<void> _addCustom() async {
    final result = await showDialog<_CustomCheckInput>(
      context: context,
      builder: (_) =>
          _CustomCheckDialog(imperial: ref.read(maintenanceImperialProvider)),
    );
    if (result == null || !mounted) return;
    final (:name, :km, :days) = result;
    setState(() {
      _items = [
        ..._items!,
        MaintenanceConfigEntity(
          bikeId: widget.bikeId,
          serviceType: ServiceType.custom,
          customId: const Uuid().v4(),
          customLabel: name,
          intervalKm: km,
          intervalDays: (days ?? 0) > 0 ? days : null,
          source: IntervalSource.user,
        ),
      ];
    });
  }

  void _selectAll() {
    if (_items == null) return;
    setState(() {
      _items = _items!.map((item) => item.copyWith(isEnabled: true)).toList();
    });
  }

  void _clearAll() {
    if (_items == null) return;
    setState(() {
      _items = _items!.map((item) => item.copyWith(isEnabled: false)).toList();
    });
  }

  Future<void> _editItem(MaintenanceConfigEntity item) async {
    final updated = await EditMaintenanceCheckSheet.show(
      context,
      config: item,
      persistImmediately: false,
    );
    if (updated != null && mounted) {
      setState(() {
        _items = _items!.map((c) {
          if (c.key == item.key) {
            return updated;
          }
          return c;
        }).toList();
      });
    }
  }

  Future<void> _saveAndContinue() async {
    if (_items == null) return;
    setState(() => _saving = true);

    await ref
        .read(maintenanceConfigProvider(widget.bikeId).notifier)
        .saveConfigs(_items!);

    if (!mounted) return;

    // First-time setup is now opened on top of wherever the rider was (the
    // "Bike added" SnackBar or bike detail), so it pops back there too
    // instead of go()-ing to the Maintenance tab and dropping the stack.
    // go() stays only as the fallback for a deep link with nothing beneath.
    if (widget.isFirstTime && !context.canPop()) {
      context.go('/home/maintenance?bikeId=${widget.bikeId}');
    } else {
      context.pop();
    }
  }

  IconData _iconForService(ServiceType type) {
    switch (type) {
      case ServiceType.fuel:
        return Icons.local_gas_station;
      case ServiceType.oilChange:
      case ServiceType.oilFilter:
        return Icons.opacity;
      case ServiceType.airFilter:
        return Icons.air;
      case ServiceType.chain:
      case ServiceType.chainTension:
        return Icons.link;
      case ServiceType.tire:
        return Icons.tire_repair;
      case ServiceType.frontDiscPads:
      case ServiceType.rearDrumPads:
      case ServiceType.brakeFluid:
      case ServiceType.brakeRotors:
        return Icons.disc_full;
      case ServiceType.sparkPlug:
        return Icons.electric_bolt;
      case ServiceType.battery:
        return Icons.battery_charging_full;
      case ServiceType.radiatorCoolant:
        return Icons.water_drop;
      case ServiceType.clutchCable:
      case ServiceType.throttleCables:
        return Icons.tune;
      case ServiceType.valveClearance:
        return Icons.build;
      case ServiceType.suspension:
      case ServiceType.forkSeals:
        return Icons.vertical_align_center;
      case ServiceType.wheelBearings:
      case ServiceType.driveBelt:
        return Icons.album;
      case ServiceType.custom:
        return Icons.handyman;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bikes = ref.watch(garageProvider).valueOrNull ?? [];
    final bike = bikes.where((b) => b.id == widget.bikeId).firstOrNull;
    final bikeName = bike?.displayName ?? context.l10n.yourMotorcycle;

    final items = _items;
    final enabledCount = items?.where((i) => i.isEnabled).length ?? 0;

    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppBar(
        title: Text(widget.isFirstTime
            ? context.l10n.setupMaintenance
            : context.l10n.editTrackedChecks),
        actions: [
          if (widget.isFirstTime)
            TextButton(
              onPressed: _saving ? null : _saveAndContinue,
              child: Text(context.l10n.skip,
                  style: TextStyle(color: context.palette.textSecondary)),
            ),
        ],
      ),
      body: items == null
          ? Center(
              child: CircularProgressIndicator(color: context.palette.primary))
          : Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppDimensions.paddingMd),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header prompt card
                        EditorialCard(
                          radius: context.shape.radiusLg,
                          padding: const EdgeInsets.all(16),
                          borderColor:
                              context.palette.primary.withValues(alpha: 0.3),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: context.palette.primary
                                          .withValues(alpha: 0.15),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(Icons.two_wheeler,
                                        color: context.palette.primary,
                                        size: 20),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      context.l10n.whatWouldLikeTrack(bikeName),
                                      style: display(context, 15),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                context.l10n.selectComponentsWantThrottleiq,
                                style: TextStyle(
                                    fontSize: 12,
                                    color: context.palette.textSecondary,
                                    height: 1.4),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Quick selection actions
                        Row(
                          children: [
                            TextButton.icon(
                              onPressed: _selectRecommended,
                              icon: const Icon(Icons.recommend, size: 16),
                              label: Text(context.l10n.recommended,
                                  style: const TextStyle(fontSize: 12)),
                            ),
                            const Spacer(),
                            TextButton(
                              onPressed: _selectAll,
                              child: Text(context.l10n.selectAll,
                                  style: const TextStyle(fontSize: 12)),
                            ),
                            TextButton(
                              onPressed: _clearAll,
                              child: Text(context.l10n.clear,
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: context.palette.textTertiary)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),

                        // Grouped Categories
                        for (final category in MaintenanceCategory.values) ...[
                          _buildCategorySection(category, items),
                          const SizedBox(height: 16),
                        ],
                        EditorialLabel(context.l10n.customChecksSection),
                        const SizedBox(height: 8),
                        for (final item in items.where((i) => i.isCustom)) ...[
                          _buildCheckTile(item),
                          const SizedBox(height: 6),
                        ],
                        DashedAddButton(
                          label: context.l10n.addCustomCheck,
                          onTap: _addCustom,
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),

                // Sticky Bottom Action Bar
                Container(
                  padding: const EdgeInsets.all(AppDimensions.paddingMd),
                  decoration: BoxDecoration(
                    color: context.palette.surface,
                    border:
                        Border(top: BorderSide(color: context.palette.border)),
                  ),
                  child: SafeArea(
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _saving ? null : _saveAndContinue,
                        child: _saving
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2, color: Colors.white),
                              )
                            : Text(
                                enabledCount > 0
                                    ? context.l10n.trackChecks(enabledCount)
                                    : context.l10n.savePreferences,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w700),
                              ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildCategorySection(
      MaintenanceCategory category, List<MaintenanceConfigEntity> allItems) {
    final categoryItems = allItems
        .where((i) => !i.isCustom && i.serviceType.category == category)
        .toList();
    if (categoryItems.isEmpty) return const SizedBox.shrink();

    final activeInCategory = categoryItems.where((i) => i.isEnabled).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            EditorialLabel(category.localizedLabel(context.l10n)),
            Text(
              context.l10n
                  .activeInCategory(activeInCategory, categoryItems.length),
              style:
                  TextStyle(fontSize: 11, color: context.palette.textTertiary),
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (final item in categoryItems) ...[
          _buildCheckTile(item),
          const SizedBox(height: 6),
        ],
      ],
    );
  }

  /// The interval pill that opens the edit sheet. issues §101.R9: it is
  /// ~24dp tall inside a row whose own tap toggles the item, so a near miss
  /// flipped the toggle. The hit box is 48dp; the pill looks the same.
  Widget _buildEditPill(MaintenanceConfigEntity item, bool isEnabled) {
    return Semantics(
      button: true,
      label: context.l10n.editInterval,
      child: GestureDetector(
        key: ValueKey('maint-config-edit-${item.key}'),
        behavior: HitTestBehavior.opaque,
        onTap: () => _editItem(item),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                boxShadow: context.panelShadow,
                color: context.palette.surface,
                borderRadius: BorderRadius.circular(context.shape.radiusFull),
                border: Border.all(color: context.palette.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    [
                      if (item.intervalKm > 0)
                        distLabel(item.intervalKm,
                            ref.watch(maintenanceImperialProvider)),
                      if (item.intervalDays != null)
                        context.l10n.daysShort(item.intervalDays!),
                    ].join(' · '),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: isEnabled
                          ? context.palette.textSecondary
                          : context.palette.textTertiary,
                    ),
                  ),
                  const SizedBox(width: 3),
                  Icon(Icons.edit_outlined,
                      size: 11, color: context.palette.textTertiary),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCheckTile(MaintenanceConfigEntity item) {
    final isEnabled = item.isEnabled;

    return Container(
      decoration: BoxDecoration(
        color: isEnabled
            ? context.palette.surfaceVariant
            : context.palette.surface.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(context.shape.radiusMd),
        border: Border.all(
          color: isEnabled
              ? context.palette.primary.withValues(alpha: 0.4)
              : context.palette.border,
        ),
      ),
      child: InkWell(
        onTap: () => _toggleItem(item.key),
        borderRadius: BorderRadius.circular(context.shape.radiusMd),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Checkbox(
                value: isEnabled,
                onChanged: (_) => _toggleItem(item.key),
                activeColor: context.palette.primary,
                visualDensity: VisualDensity.compact,
              ),
              const SizedBox(width: 4),
              Icon(
                _iconForService(item.serviceType),
                size: 20,
                color: isEnabled
                    ? context.palette.primary
                    : context.palette.textTertiary,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      configLabel(item, context.l10n),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight:
                            isEnabled ? FontWeight.w600 : FontWeight.w500,
                        color: isEnabled
                            ? context.palette.textPrimary
                            : context.palette.textTertiary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.serviceType.localizedDescription(context.l10n),
                      style: TextStyle(
                        fontSize: 11,
                        color: context.palette.textTertiary,
                        height: 1.2,
                      ),
                    ),
                    if (item.notes != null &&
                        item.notes!.trim().isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Icon(Icons.notes,
                              size: 11, color: context.palette.primary),
                          const SizedBox(width: 3),
                          Expanded(
                            child: Text(
                              item.notes!.trim(),
                              style: TextStyle(
                                fontSize: 11,
                                fontStyle: FontStyle.italic,
                                color: context.palette.textSecondary,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _buildEditPill(item, isEnabled),
            ],
          ),
        ),
      ),
    );
  }
}

/// What the "add custom check" dialog hands back.
typedef _CustomCheckInput = ({String name, double km, int? days});

/// Owns its text controllers so they are disposed with the dialog's state,
/// after the exit animation, not the moment `showDialog` resolves while the
/// TextFields are still attached (issues §101.R10). Scrolls so the three
/// fields stay reachable with the keyboard open on a small screen.
class _CustomCheckDialog extends StatefulWidget {
  final bool imperial;

  const _CustomCheckDialog({required this.imperial});

  @override
  State<_CustomCheckDialog> createState() => _CustomCheckDialogState();
}

class _CustomCheckDialogState extends State<_CustomCheckDialog> {
  final _nameCtrl = TextEditingController();
  final _kmCtrl = TextEditingController();
  final _daysCtrl = TextEditingController();
  String? _nameError;
  String? _intervalError;

  /// Stays open, saying what's missing, until there is a name and an interval.
  void _submit() {
    final l10n = context.l10n;
    final name = _nameCtrl.text.trim();
    final km = typedToKm(
        parseLocalizedDistance(_kmCtrl.text.trim(), l10n.localeName, min: 0) ??
            0,
        widget.imperial);
    final days = parseLocalizedInt(_daysCtrl.text.trim(), min: 0);
    setState(() {
      _nameError = name.isEmpty ? l10n.requiredField : null;
      _intervalError =
          km <= 0 && (days ?? 0) <= 0 ? l10n.intervalNeedKmOrDays : null;
    });
    if (_nameError != null || _intervalError != null) return;
    Navigator.of(context).pop((name: name, km: km, days: days));
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _kmCtrl.dispose();
    _daysCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final unit = distanceUnitLabel(l10n, widget.imperial);
    return AlertDialog(
      title: Text(l10n.addCustomCheck),
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameCtrl,
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
                labelText: l10n.customCheckName,
                hintText: l10n.eGRadiatorFlush,
                errorText: _nameError),
          ),
          TextField(
            controller: _kmCtrl,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
                labelText: l10n.intervalDistanceKm(unit),
                suffixText: unit,
                errorText: _intervalError,
                errorMaxLines: 2),
          ),
          TextField(
            controller: _daysCtrl,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
                labelText: l10n.intervalDaysLabel, suffixText: l10n.daysUnit),
          ),
        ],
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.cancelAction)),
        ElevatedButton(onPressed: _submit, child: Text(l10n.addAction)),
      ],
    );
  }
}
