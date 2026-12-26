import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';

import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/services/cloudinary_upload_service.dart'
    show kMaxUploadImageEdge;
import '../../../../core/services/last_known_position.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../shared/widgets/map_location_picker.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/repositories/place_repository.dart';
import '../../data/services/nominatim_service.dart';
import '../../data/utils/geohash_utils.dart';
import '../../data/utils/image_compression_utils.dart';
import '../../domain/entities/place_entity.dart';
import '../providers/places_provider.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/utils/error_reporter.dart';
import '../../domain/place_tags.dart';
import '../place_category_l10n.dart';
import '../place_tag_l10n.dart';
import '../../../../core/utils/image_pick.dart';
import '../../../../core/utils/firebase_error_mapper.dart';
import '../../../forums/presentation/widgets/code_point_limit.dart';

/// On the world view, a pan below this zoom is looking around, not a pick:
/// one pixel is hundreds of metres.
const _minPickZoom = 11.0;

/// "Add a place" form — the location defaults to the rider's current GPS fix
/// but can be moved anywhere via the map pin picker, computes its geohash
/// from wherever the pin ends up, and creates it via [PlaceRepository.addPlace].
class AddPlaceScreen extends ConsumerStatefulWidget {
  const AddPlaceScreen({super.key});

  @override
  ConsumerState<AddPlaceScreen> createState() => _AddPlaceScreenState();
}

class _AddPlaceScreenState extends ConsumerState<AddPlaceScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _hoursCtrl = TextEditingController();
  PlaceCategory _selectedCategory = PlaceCategory.fuel;

  /// Rider tags for the place. Only tags valid for [_selectedCategory] are
  /// offered, and switching category drops any that no longer apply.
  final Set<PlaceTag> _tags = {};
  bool _submitting = false;
  LatLng? _pickedLocation;

  /// The map's starting camera: the world, or where the phone last was,
  /// until the first fix, then fixed, so a later position refresh can't
  /// remount the map under the rider's pin. Never a saved location by itself
  /// (grill §3.5.3): only a real fix or a deliberate pin is.
  LatLng _center = worldViewCenter;

  /// Local path of the one optional photo. Null means "no photo" — which is
  /// a perfectly valid submission, not an incomplete one.
  String? _photoPath;

  /// True while the "use the pin's location" reverse-geocode is in flight.
  bool _lookingUpAddress = false;

  @override
  void initState() {
    super.initState();
    // Seed the pick from the rider's GPS fix as soon as there is one, so the
    // common case ("add the place I'm standing at") needs no panning. Never
    // overwrites a pin the rider has already moved.
    //
    // The provider's fix is from whenever it was first read, so ask for a new
    // one (after the frame) and ignore the old value while it loads.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.invalidate(currentPositionProvider);
      ref.listenManual<AsyncValue<Position>>(currentPositionProvider,
          (_, next) {
        final pos = next.valueOrNull;
        if (next.isLoading || pos == null || _pickedLocation != null) return;
        final here = LatLng(pos.latitude, pos.longitude);
        setState(() {
          _center = here;
          // An old last-known fix only centres the map: the rider places it.
          if (!isStaleFix(pos)) _pickedLocation = here;
        });
      }, fireImmediately: true);
      unawaited(_openOnLastKnown());
    });
  }

  /// Only centres the map; the fix above may already have done better.
  Future<void> _openOnLastKnown() async {
    final last = await lastKnownPosition();
    if (last == null || !mounted) return;
    if (_center != worldViewCenter || _pickedLocation != null) return;
    setState(() => _center = last);
  }

  void _showPickLocationHint() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.pickLocationMapFirst)),
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _addressCtrl.dispose();
    _phoneCtrl.dispose();
    _hoursCtrl.dispose();
    super.dispose();
  }

  /// Offers camera or gallery, then stores the chosen path. Cancelling at
  /// either step leaves the form exactly as it was — the photo is optional,
  /// so backing out is a normal outcome, never an error.
  Future<void> _pickPhoto() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: context.palette.surface,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.photo_camera_outlined,
                  color: sheetContext.palette.primary),
              title: Text(sheetContext.l10n.takeAPhoto,
                  style: TextStyle(color: sheetContext.palette.textPrimary)),
              onTap: () => Navigator.of(sheetContext).pop(ImageSource.camera),
            ),
            ListTile(
              leading: Icon(Icons.photo_library_outlined,
                  color: sheetContext.palette.primary),
              title: Text(sheetContext.l10n.chooseFromGallery,
                  style: TextStyle(color: sheetContext.palette.textPrimary)),
              onTap: () => Navigator.of(sheetContext).pop(ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;

    try {
      final xfile = await ignoreActivePicker(ImagePicker().pickImage(
          source: source,
          imageQuality: 80,
          maxWidth: kMaxUploadImageEdge.toDouble(),
          maxHeight: kMaxUploadImageEdge.toDouble()));
      if (xfile == null || !mounted) return;
      setState(() => _photoPath = xfile.path);
    } catch (e, st) {
      // issues §101.P7: log the raw exception; riders get plain text.
      reportNonFatal(e, st, reason: 'image picker');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.couldNotOpenCamera)),
      );
    }
  }

  /// Best-effort reverse geocode of wherever the pin currently sits, used to
  /// give the (optional) address field a starting point. Explicitly
  /// rider-triggered rather than firing on every map pan — see
  /// [NominatimService].
  Future<void> _fillAddressFromPin() async {
    if (_lookingUpAddress) return;
    final location = _pickedLocation;
    if (location == null) return _showPickLocationHint();

    setState(() => _lookingUpAddress = true);
    try {
      final suggestion = await NominatimService().reverseGeocode(
        latitude: location.latitude,
        longitude: location.longitude,
      );
      if (!mounted) return;
      if (suggestion == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.couldntLookThatSpot),
          ),
        );
        return;
      }
      // Overwrites rather than appends: the rider asked for the pin's
      // address, and anything already typed was their own earlier draft.
      _addressCtrl.text = suggestion;
      _addressCtrl.selection =
          TextSelection.collapsed(offset: suggestion.length);
    } finally {
      if (mounted) setState(() => _lookingUpAddress = false);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate() || _submitting) return;
    final uid = ref.read(currentUserProvider)?.uid;
    if (uid == null) return;

    final location = _pickedLocation;
    if (location == null) return _showPickLocationHint();

    setState(() => _submitting = true);
    try {
      final geohash =
          GeohashUtils.encode(location.latitude, location.longitude);

      // The photo is a nice-to-have, so a failed upload must not cost the
      // rider the whole submission — warn and save the place without it.
      final photoUrls = <String>[];
      if (_photoPath != null) {
        try {
          final compressed =
              await ImageCompressionUtils.compressImage(_photoPath!);
          photoUrls.add(await PlaceRepository()
              .uploadPlacePhoto(uid, compressed ?? File(_photoPath!)));
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(context.l10n.photoDidntUploadSaving),
              ),
            );
          }
        }
      }

      final place = PlaceEntity(
        id: '', // Firestore assigns the id via addPlace()'s collection.add().
        name: _nameCtrl.text.trim(),
        category: _selectedCategory,
        latitude: location.latitude,
        longitude: location.longitude,
        geohash: geohash,
        // Address is optional now; PlaceEntity.address is non-nullable, so
        // "not given" is the empty string — the same shape an Overpass import
        // already produces for a node with no addr:* tags, which
        // place_detail_screen already renders as "no address".
        address: _addressCtrl.text.trim(),
        phone: _phoneCtrl.text.trim().isEmpty ? null : _phoneCtrl.text.trim(),
        hours: _hoursCtrl.text.trim().isEmpty ? null : _hoursCtrl.text.trim(),
        photoUrls: photoUrls,
        createdBy: uid,
        createdAt: DateTime.now(),
        tags: {
          for (final tag in _tags)
            if (tag.categories.contains(_selectedCategory)) tag,
        },
      );

      await PlaceRepository().addPlace(place);

      // Pop with a result rather than invalidating here: this screen is
      // pushed on top of PlacesListScreen (same Navigator), and
      // nearbyPlacesProvider drives PlacesListScreen.build's
      // placesAsync.when directly — invalidating it swaps that screen's
      // list for a loading spinner. A same-tick "pop, then invalidate"
      // reorder isn't a strong enough guarantee against Flutter's
      // "'_dependents.isEmpty': is not true" InheritedElement assertion
      // (forum_thread_screen.dart hit the identical crash again even after
      // that reorder — Navigator.pop schedules route removal, it doesn't
      // complete it synchronously, so both tree mutations can still land in
      // the same frame). Returning a result here and having the caller
      // invalidate only after context.push's OWN future resolves (i.e.
      // after this route's entire removal, including its exit transition,
      // has actually finished — see PlacesListScreen) is a materially
      // stronger guarantee than the same-tick reorder, applied
      // preemptively here since this screen has the identical shape —
      // not yet confirmed against a live repro the way the forum crash was.
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(_selectedCategory == PlaceCategory.aiCamera
                ? context.l10n.placeAddedOnRideMap
                : context.l10n.placeAdded)));
        context.pop(true);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(context.l10n
                .couldNotAddPlace(mapFirestoreError(e, context.l10n)))),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  /// The optional-photo control: an empty "add one" tile, or a preview with a
  /// remove button once something is chosen. Never blocks submission.
  Widget _buildPhotoPicker() {
    if (_photoPath == null) {
      return InkWell(
        onTap: _submitting ? null : _pickPhoto,
        borderRadius: BorderRadius.circular(context.shape.radiusXl),
        child: Container(
          height: 96,
          decoration: BoxDecoration(
            boxShadow: context.panelShadow,
            color: context.palette.surface,
            borderRadius: BorderRadius.circular(context.shape.radiusXl),
            border: Border.all(color: context.palette.border),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_a_photo_outlined,
                  size: 22, color: context.palette.textSecondary),
              const SizedBox(height: 6),
              Text(
                context.l10n.addPhotoOptional,
                style: TextStyle(
                    fontSize: 13, color: context.palette.textSecondary),
              ),
              const SizedBox(height: 2),
              Text(
                context.l10n.shopfrontPictureMakesThis,
                style: TextStyle(
                    fontSize: 11, color: context.palette.textSecondary),
              ),
            ],
          ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(context.shape.radiusXl),
      child: Stack(
        children: [
          Image.file(
            File(_photoPath!),
            height: 160,
            width: double.infinity,
            fit: BoxFit.cover,
            // A picked file can vanish (cache eviction, revoked permission)
            // between selection and build — fall back rather than throwing
            // an exception box into the middle of the form.
            errorBuilder: (_, __, ___) => Container(
              height: 160,
              color: context.palette.surface,
              alignment: Alignment.center,
              child: Text(context.l10n.couldntLoadThatPhoto,
                  style: TextStyle(
                      fontSize: 12, color: context.palette.textSecondary)),
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: Row(
              children: [
                _photoAction(
                  icon: Icons.edit,
                  tooltip: context.l10n.replacePhoto,
                  onTap: _submitting ? null : _pickPhoto,
                ),
                const SizedBox(width: 8),
                _photoAction(
                  icon: Icons.close,
                  tooltip: context.l10n.removePhoto,
                  onTap: _submitting
                      ? null
                      : () => setState(() => _photoPath = null),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _photoAction({
    required IconData icon,
    required String tooltip,
    required VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.black54,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Tooltip(
          message: tooltip,
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: Icon(icon, size: 18, color: Colors.white),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      appBar: AppBar(title: Text(context.l10n.addPlace)),
      body: SingleChildScrollView(
        // The last button clears the Android navigation bar (edge-to-edge).
        padding: const EdgeInsets.all(AppDimensions.paddingMd) +
            EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(context.l10n.location,
                  style: TextStyle(
                      fontSize: 13, color: context.palette.textSecondary)),
              const SizedBox(height: 8),
              MapLocationPicker(
                // Keyed by center so the map remounts (and re-centers) once
                // a known position replaces the world view — FlutterMap's
                // initialCenter is only read once per widget instance, not
                // reactive to prop changes on an already-mounted map.
                key: ValueKey(_center),
                initialCenter: _center,
                initialZoom: _center == worldViewCenter ? worldViewZoom : 15,
                // The picker also reports its initial camera (the world
                // view, or an old fix) — that isn't a pick.
                onLocationChanged: (latLng, zoom) {
                  if (latLng == _center) return;
                  final tooFarOut =
                      _center == worldViewCenter && zoom < _minPickZoom;
                  _pickedLocation = tooFarOut ? null : latLng;
                },
              ),
              const SizedBox(height: 20),
              Text(context.l10n.category,
                  style: TextStyle(
                      fontSize: 13, color: context.palette.textSecondary)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                // Checkposts are reported from the ride menu. Cameras are
                // added here and show on the ride map, not the Places hub.
                children: PlaceCategory.values
                    .where((c) => c != PlaceCategory.police)
                    .map((category) {
                  final selected = category == _selectedCategory;
                  return GestureDetector(
                    onTap: () => setState(() {
                      _selectedCategory = category;
                      _tags
                          .removeWhere((t) => !t.categories.contains(category));
                    }),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: selected
                            ? context.palette.primary.withValues(alpha: 0.15)
                            : context.palette.surface,
                        borderRadius:
                            BorderRadius.circular(context.shape.radiusFull),
                        border: Border.all(
                            color: selected
                                ? context.palette.primary
                                : context.palette.border),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(category.icon,
                              style: const TextStyle(fontSize: 13)),
                          const SizedBox(width: 6),
                          Text(
                            category.localizedName(context.l10n),
                            style: TextStyle(
                              fontSize: 13,
                              color: selected
                                  ? context.palette.primary
                                  : context.palette.textSecondary,
                              fontWeight: selected
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
              if (PlaceTag.forCategory(_selectedCategory).isNotEmpty) ...[
                const SizedBox(height: 20),
                Text(context.l10n.addPlaceFeaturesLabel,
                    style: TextStyle(
                        fontSize: 13, color: context.palette.textSecondary)),
                const SizedBox(height: 2),
                Text(context.l10n.addPlaceFeaturesHint,
                    style: TextStyle(
                        fontSize: 11, color: context.palette.textTertiary)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final tag in PlaceTag.forCategory(_selectedCategory))
                      FilterChip(
                        label: Text(
                            '${tag.icon} ${tag.localizedName(context.l10n)}'),
                        selected: _tags.contains(tag),
                        onSelected: (on) => setState(
                            () => on ? _tags.add(tag) : _tags.remove(tag)),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 20),
              TextFormField(
                controller: _nameCtrl,
                // firestore.rules' caps: over them the place is refused.
                inputFormatters: const [CodePointLimit(200)],
                style: TextStyle(color: context.palette.textPrimary),
                decoration: InputDecoration(
                    labelText: context.l10n.nameStar,
                    hintText: context.l10n.eGRahmanMotors),
                validator: (v) => v == null || v.trim().isEmpty
                    ? context.l10n.requiredField
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _addressCtrl,
                inputFormatters: const [CodePointLimit(1000)],
                style: TextStyle(color: context.palette.textPrimary),
                maxLines: 2,
                minLines: 1,
                // No validator: the pin already says exactly where this is.
                // An address here is a convenience for the next rider, not a
                // requirement — demanding one just made people type junk.
                decoration: InputDecoration(
                  labelText: context.l10n.addressOptional,
                  hintText: context.l10n.eGBesideOmuk,
                  helperMaxLines: 3,
                  helperText: context.l10n.writeItWayYoud,
                  helperStyle: TextStyle(
                      fontSize: 11, color: context.palette.textSecondary),
                ),
              ),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: _lookingUpAddress ? null : _fillAddressFromPin,
                  icon: _lookingUpAddress
                      ? const SizedBox(
                          height: 14,
                          width: 14,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.my_location, size: 16),
                  label: Text(
                    _lookingUpAddress
                        ? context.l10n.lookingUp
                        : context.l10n.usePinsArea,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              _buildPhotoPicker(),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phoneCtrl,
                inputFormatters: const [CodePointLimit(100)],
                keyboardType: TextInputType.phone,
                style: TextStyle(color: context.palette.textPrimary),
                decoration: InputDecoration(
                    labelText: context.l10n.phoneOptional),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _hoursCtrl,
                inputFormatters: const [CodePointLimit(1000)],
                style: TextStyle(color: context.palette.textPrimary),
                decoration: InputDecoration(
                  labelText: context.l10n.hoursOptional,
                  hintText: context.l10n.eG9am9pm,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submitting ? null : _submit,
                child: _submitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : Text(context.l10n.addPlace),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
