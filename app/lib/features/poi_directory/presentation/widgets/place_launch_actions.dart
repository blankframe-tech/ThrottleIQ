import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/services/app_modules.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../ride/presentation/providers/ride_recording_provider.dart';
import '../../../ride/presentation/widgets/recording_gate.dart';
import '../../domain/entities/place_entity.dart';
import '../../domain/place_directions.dart';

/// The one-tap hand-offs every place surface shares — the detail screen,
/// the hub's list cards, the map carousel and the Saved tab — so "Directions"
/// asks the same record-this-ride question and fails the same way wherever
/// the rider taps it.
abstract final class PlaceLaunchActions {
  /// SharedPreferences key for a remembered "Record this ride?" answer —
  /// `'record'` or `'directions'`; absent means ask every time.
  static const directionsChoiceKey = 'place_directions_record_choice';

  /// Whether to record a ride alongside the directions. Asked rather than
  /// assumed (grill §3.2.2): the button used to start a recording
  /// silently, which a rider who only wanted the route never agreed to.
  /// Returns null when the rider backed out of the sheet, in which case
  /// nothing launches at all.
  static Future<bool?> _shouldRecord(
      BuildContext context, WidgetRef ref) async {
    // A ride already running is just carried on — nothing to ask.
    final status = ref.read(rideRecordingProvider).status;
    if (status != RecordingStatus.idle && status != RecordingStatus.completed) {
      return false;
    }
    // Ride tracking is off: directions only, nothing to ask.
    if (!ref.read(appModulesProvider).rideTracking) return false;
    final prefs = await SharedPreferences.getInstance();
    final remembered = prefs.getString(directionsChoiceKey);
    if (remembered == 'record') return true;
    if (remembered == 'directions') return false;
    if (!context.mounted) return null;

    final answer = await showModalBottomSheet<(bool, bool)>(
      context: context,
      backgroundColor: context.palette.surface,
      builder: (_) => const _RecordChoiceSheet(),
    );
    if (answer == null) return null;
    final (record, dontAskAgain) = answer;
    if (dontAskAgain) {
      await prefs.setString(
          directionsChoiceKey, record ? 'record' : 'directions');
    }
    return record;
  }

  /// Opens the rider's maps app at driving directions to [place].
  ///
  /// `LaunchMode.externalApplication` matters: the default mode can open the
  /// link in an in-app webview on Android, which produces a *map of the route*
  /// with no live guidance — the opposite of what "Directions" promises. This
  /// forces the real Google Maps app (or the browser if it isn't installed).
  ///
  /// On iOS, if that fails outright we retry with Apple Maps, which is always
  /// present. A failure on either is reported rather than swallowed: a button
  /// that silently does nothing is worse than one that says why.
  static Future<void> openDirections(
    BuildContext context,
    WidgetRef ref,
    PlaceEntity place,
  ) async {
    final record = await _shouldRecord(context, ref);
    if (record == null) return;

    // Started *before* handing off to the external app, not after: once
    // launchUrl backgrounds ThrottleIQ, there is no foreground window left for
    // a location-permission prompt (or the recording service) to start in.
    // Bounded so a slow start never holds the directions back for good.
    if (record && context.mounted) {
      await ref
          .read(rideRecordingProvider.notifier)
          .startRide()
          .timeout(const Duration(seconds: 15), onTimeout: () {});
      if (!context.mounted) return;
      final result = ref.read(rideRecordingProvider);
      if (result.status == RecordingStatus.idle && result.error != null) {
        showRecordingBlockedSnackBar(context, result);
        // A remembered "record" must not keep failing with no way back.
        final prefs = await SharedPreferences.getInstance();
        await prefs.remove(directionsChoiceKey);
      }
    }

    if (!context.mounted) return;
    await openDirectionsTo(
      context,
      latitude: place.latitude,
      longitude: place.longitude,
      label: place.name,
    );
  }

  /// The launch half of [openDirections], for a point that isn't a place
  /// (the parked bike): Google Maps, then Apple Maps on iOS, then a snackbar.
  static Future<void> openDirectionsTo(
    BuildContext context, {
    required double latitude,
    required double longitude,
    required String label,
  }) async {
    final google = googleMapsDirectionsUri(
      latitude: latitude,
      longitude: longitude,
    );

    var launched = false;
    try {
      launched = await launchUrl(google, mode: LaunchMode.externalApplication);
    } catch (_) {
      launched = false;
    }

    // §97.6: Replaced Platform.isIOS with defaultTargetPlatform for better testability
    // and adherence to Flutter platform checks.
    if (!launched && defaultTargetPlatform == TargetPlatform.iOS) {
      final apple = appleMapsDirectionsUri(
        latitude: latitude,
        longitude: longitude,
        label: label,
      );
      try {
        launched = await launchUrl(apple, mode: LaunchMode.externalApplication);
      } catch (_) {
        launched = false;
      }
    }

    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.couldntOpenMapsApp)),
      );
    }
  }

  /// Opens the dialler at [uri] (from [telUri]). [onFailed] replaces the
  /// snackbar where one would be hidden (under a modal sheet).
  static Future<void> call(BuildContext context, Uri uri,
      {VoidCallback? onFailed}) async {
    var launched = false;
    try {
      launched = await launchUrl(uri);
    } catch (_) {
      launched = false;
    }
    if (!launched && context.mounted) {
      if (onFailed != null) return onFailed();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.couldntOpenDialler)),
      );
    }
  }
}

/// "Record this ride in ThrottleIQ?" asked before the Directions hand-off.
/// Pops `(record, dontAskAgain)`.
class _RecordChoiceSheet extends StatefulWidget {
  const _RecordChoiceSheet();

  @override
  State<_RecordChoiceSheet> createState() => _RecordChoiceSheetState();
}

class _RecordChoiceSheetState extends State<_RecordChoiceSheet> {
  bool _dontAskAgain = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(context.l10n.recordThisRideThrottleiq,
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: context.palette.textPrimary)),
            const SizedBox(height: 6),
            Text(
              context.l10n.mapsAppGivesDirections,
              style:
                  TextStyle(fontSize: 14, color: context.palette.textSecondary),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context, (true, _dontAskAgain)),
              icon: const Icon(Icons.fiber_manual_record, size: 18),
              label: Text(context.l10n.recordGo),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => Navigator.pop(context, (false, _dontAskAgain)),
              icon: const Icon(Icons.directions, size: 18),
              label: Text(context.l10n.justDirections),
            ),
            const SizedBox(height: 4),
            CheckboxListTile(
              value: _dontAskAgain,
              onChanged: (v) => setState(() => _dontAskAgain = v ?? false),
              title: Text(context.l10n.dontAskAgain,
                  style: TextStyle(
                      fontSize: 14, color: context.palette.textSecondary)),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
              activeColor: context.palette.primary,
            ),
          ],
        ),
      ),
    );
  }
}
