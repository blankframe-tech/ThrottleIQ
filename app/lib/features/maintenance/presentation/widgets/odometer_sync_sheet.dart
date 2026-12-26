import 'dart:io';
import 'package:flutter/material.dart';
import '../../../../core/utils/parse_localized_number.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/utils/error_reporter.dart';
import '../../../../shared/widgets/editorial.dart';
import '../../../garage/domain/entities/bike_entity.dart';
import '../../../garage/presentation/providers/garage_provider.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/utils/image_pick.dart';
import '../providers/maintenance_provider.dart'
    show maintenanceImperialProvider;
import 'maintenance_format.dart';

class OdometerSyncSheet extends ConsumerStatefulWidget {
  final BikeEntity bike;

  const OdometerSyncSheet({super.key, required this.bike});

  static Future<void> show(BuildContext context, BikeEntity bike) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => OdometerSyncSheet(bike: bike),
    );
  }

  @override
  ConsumerState<OdometerSyncSheet> createState() => _OdometerSyncSheetState();
}

class _OdometerSyncSheetState extends ConsumerState<OdometerSyncSheet> {
  final _odometerCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _capturedImagePath;
  bool _syncing = false;

  /// The field is in miles for a rider on miles; saved in km.
  late final bool _imperial = ref.read(maintenanceImperialProvider);
  late final String _odoPrefill =
      inRiderUnit(widget.bike.currentOdometerKm, _imperial).toStringAsFixed(0);
  double? _toKm(double? typed) => typed == null || !_imperial
      ? typed
      // Left alone: the exact reading, not one rounded to a mile.
      : _odometerCtrl.text == _odoPrefill
          ? widget.bike.currentOdometerKm
          : typed / kmToMi;

  @override
  void initState() {
    super.initState();
    _odometerCtrl.text = _odoPrefill;
  }

  @override
  void dispose() {
    _odometerCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final picker = ImagePicker();
      final xfile = await ignoreActivePicker(picker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1600,
      ));
      if (xfile == null || !mounted) return;

      // The photo is a reference to read from, not a scan: there is no
      // on-device OCR (the old 900 ms "scanning" overlay only ever proposed
      // the app's own current value — issues §94.4). The rider types the
      // number they see.
      setState(() => _capturedImagePath = xfile.path);
    } catch (e, st) {
      // Picker unavailable (a cancel returns null, not an error).
      reportNonFatal(e, st, reason: 'Odometer sync: photo pick failed');
    }
  }

  Future<void> _confirmSync() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _syncing = true);

    final newKm = _toKm(parseLocalizedDistance(
            _odometerCtrl.text.trim(), context.l10n.localeName)) ??
        0.0;
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    final nav = Navigator.of(context);
    final palette = context.palette;

    var shownKm = newKm;
    try {
      // The odometer the bike really shows now: below the tracked total the
      // baseline is floored, so the entered number may not be what stuck.
      final actual = await ref.read(garageProvider.notifier).syncOdometer(
            bikeId: widget.bike.id,
            newOdometerKm: newKm,
          );
      shownKm = actual ?? newKm;
    } catch (e, st) {
      // Keep the sheet open and the button usable so the rider can retry.
      reportNonFatal(e, st, reason: 'Odometer sync: save failed');
      if (mounted) setState(() => _syncing = false);
      messenger.showSnackBar(SnackBar(content: Text(l10n.odometerSyncFailed)));
      return;
    }

    if (!mounted) return;
    nav.pop();

    messenger.showSnackBar(
      SnackBar(
        backgroundColor: palette.surfaceVariant,
        content: Row(
          children: [
            Icon(Icons.check_circle, color: palette.success, size: 18),
            const SizedBox(width: 8),
            Text(
              l10n.odometerSyncedKm(
                  inRiderUnit(shownKm, _imperial).toStringAsFixed(0),
                  distanceUnitLabel(l10n, _imperial)),
              style: TextStyle(color: palette.textPrimary),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final currentOdo = inRiderUnit(widget.bike.currentOdometerKm, _imperial);
    final unit = distanceUnitLabel(context.l10n, _imperial);
    final parsedEntered = parseLocalizedDistance(
            _odometerCtrl.text.trim(), context.l10n.localeName) ??
        currentOdo;
    // Rounded like the field shows it, so an unchanged reading is not a
    // "0 km reduction".
    final delta = (parsedEntered - currentOdo).round();

    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.paddingMd,
        16,
        AppDimensions.paddingMd,
        16 + bottomInset,
      ),
      decoration: BoxDecoration(
        boxShadow: context.panelShadow,
        color: context.palette.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: Border.all(color: context.palette.border),
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle bar
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: context.palette.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Title
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: context.palette.primary.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.speed,
                        color: context.palette.primary, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(context.l10n.syncOdometer,
                            style: display(context, 18)),
                        Text(
                          context.l10n
                              .alignThrottleiqWith(widget.bike.displayName),
                          style: TextStyle(
                              fontSize: 12,
                              color: context.palette.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              Text(
                context.l10n.rodeOfflineWithoutPhone,
                style: TextStyle(
                    fontSize: 12,
                    color: context.palette.textTertiary,
                    height: 1.4),
              ),
              const SizedBox(height: 16),

              // Photo capture cards
              if (_capturedImagePath != null) ...[
                Stack(
                  children: [
                    Container(
                      height: 140,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(context.shape.radiusMd),
                        border: Border.all(color: context.palette.border),
                        image: DecorationImage(
                          image: FileImage(File(_capturedImagePath!)),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: GestureDetector(
                        onTap: () => setState(() => _capturedImagePath = null),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.6),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.close,
                              color: Colors.white, size: 16),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(context.l10n.odometerPhotoHelper,
                    style: TextStyle(
                        fontSize: 11.5, color: context.palette.textSecondary)),
                const SizedBox(height: 12),
              ] else ...[
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _pickImage(ImageSource.camera),
                        icon: const Icon(Icons.camera_alt_outlined, size: 18),
                        label: Text(context.l10n.takePhoto,
                            style: const TextStyle(fontSize: 13)),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: BorderSide(color: context.palette.border),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _pickImage(ImageSource.gallery),
                        icon:
                            const Icon(Icons.photo_library_outlined, size: 18),
                        label: Text(context.l10n.fromPhotos,
                            style: const TextStyle(fontSize: 13)),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: BorderSide(color: context.palette.border),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],

              // Current & Detected Odometer Fields
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: context.palette.surfaceVariant,
                  borderRadius: BorderRadius.circular(context.shape.radiusMd),
                  border: Border.all(color: context.palette.border),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(context.l10n.currentAppOdometer,
                            style: TextStyle(
                                fontSize: 12,
                                color: context.palette.textSecondary)),
                        Text(
                            '${currentOdo.toStringAsFixed(0)} ${_imperial ? 'mi' : 'km'}',
                            style: display(context, 13, letterSpacing: 0)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _odometerCtrl,
                      keyboardType: TextInputType.number,
                      style: display(context, 18, letterSpacing: 1),
                      decoration: InputDecoration(
                        labelText:
                            context.l10n.physicalInstrumentClusterReading,
                        suffixText: unit,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(context.shape.radiusMd),
                        ),
                      ),
                      onChanged: (_) => setState(() {}),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return context.l10n.requiredField;
                        }
                        final numVal = parseLocalizedDistance(
                            v.trim(), context.l10n.localeName,
                            min: 0, max: 2000000);
                        // Can't be below the km GPS has already tracked: the
                        // baseline would go negative (issues §101.R7).
                        if (numVal == null ||
                            numVal + 0.5 <
                                inRiderUnit(
                                    widget.bike.totalDistanceKm, _imperial)) {
                          return context.l10n.enterValidPositiveNumber;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          delta >= 0
                              ? Icons.add_circle_outline
                              : Icons.info_outline,
                          size: 14,
                          color: delta >= 0
                              ? context.palette.success
                              : context.palette.attention,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          delta >= 0
                              ? context.l10n.kmAddedOfflineRiding(
                                  delta.toStringAsFixed(0), unit)
                              : context.l10n.kmReductionCalibratingBaseline(
                                  delta.abs().toStringAsFixed(0), unit),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: delta >= 0
                                ? context.palette.success
                                : context.palette.attention,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Confirm button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _syncing ? null : _confirmSync,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: _syncing
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white),
                        )
                      : Text(context.l10n.confirmSyncOdometer,
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
