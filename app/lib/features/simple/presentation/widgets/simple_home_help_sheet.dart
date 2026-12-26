import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/emergency_numbers.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/services/phone_country.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/error_reporter.dart';
import '../../../poi_directory/domain/place_directions.dart';
import '../../../poi_directory/presentation/providers/places_provider.dart';
import '../../../poi_directory/presentation/widgets/place_launch_actions.dart';
import '../../../profile/domain/entities/emergency_contact_entity.dart';
import '../../../profile/presentation/providers/emergency_contacts_provider.dart';
import '../../../profile/presentation/widgets/settings_emergency_contacts_section.dart';
import '../../../../shared/widgets/ltr_text.dart';

/// The SMS app at [phone] with [body] (which gets a Google Maps link to
/// [lat],[lng]) typed in. The rider still presses send: nothing goes out on
/// its own. The body goes in `query`: `queryParameters` would encode spaces
/// as `+`, which SMS apps show literally.
Uri locationSmsUri(
    String phone, double lat, double lng, String Function(String link) body) {
  final link = 'https://maps.google.com/?q=$lat,$lng';
  return Uri(
    scheme: 'sms',
    path: telUri(phone)?.path ?? phone.trim(),
    query: 'body=${Uri.encodeComponent(body(link))}',
  );
}

/// The public emergency number the red button dials: ambulance, or the
/// all-services number where there is one. Checked 2026-12-26.
///
/// Goes by the [country] the phone is in. Only when that is unknown does it
/// guess from the app language and the phone's [region].
String emergencyNumberFor(String languageCode,
        {String? region, String? country}) =>
    country != null
        ? emergencyNumberIn(country)
        : _emergencyNumberByLanguage(languageCode, region);

String _emergencyNumberByLanguage(String languageCode, String? region) =>
    switch ((languageCode, region)) {
      ('es', 'ES') => '112',
      ('es', _) || ('fr', 'CA') => '911',
      ('pt', 'PT') => '112',
      ('pt', _) => '192', // SAMU; 112 reaches the police in Brazil
      ('ta', 'LK') => '1990',
      ('ur', 'IN') => '112',
      ('ur', _) => '1122',
      ('hi' || 'ta' || 'te', _) => '112',
      ('de' || 'fr' || 'it' || 'nl' || 'sv', _) => '112',
      ('id' || 'ja', _) => '119',
      ('ne', _) => '102',
      ('th', _) => '1669',
      ('vi', _) => '115',
      _ => '999',
    };

/// The red SOS in every Simple tab's app bar: opens [SimpleHomeHelpSheet].
/// An icon, so it fits next to the title at any text size; IconButton is 48dp.
class SimpleEmergencyButton extends StatelessWidget {
  const SimpleEmergencyButton({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return IconButton.filled(
      key: const Key('simple_home_help'),
      tooltip: context.l10n.simpleHomeHelp,
      style: IconButton.styleFrom(
        backgroundColor: p.danger,
        foregroundColor: AppTheme.dangerForeground(p),
      ),
      onPressed: () => SimpleHomeHelpSheet.show(context),
      icon: const Icon(Icons.sos),
    );
  }
}

/// [SimpleEmergencyButton]'s sheet: call or text the rider's emergency contacts
/// (the same ones as Settings), or add the first one right here.
class SimpleHomeHelpSheet extends ConsumerWidget {
  const SimpleHomeHelpSheet({super.key});

  static Future<void> show(BuildContext context) => showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (_) => const SimpleHomeHelpSheet(),
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final country = ref.watch(phoneCountryProvider);
    final number = emergencyNumberFor(
        Localizations.localeOf(context).languageCode,
        region: View.of(context).platformDispatcher.locale.countryCode,
        country: country.valueOrNull);
    final contacts = ref.watch(myEmergencyContactsProvider);
    final list = contacts.valueOrNull ?? const <EmergencyContactEntity>[];
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.simpleHomeHelpTitle,
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(l10n.simpleHomeHelpBody),
            const SizedBox(height: 16),
            // Always there: a new rider has no contacts to call yet.
            FilledButton.icon(
              key: const Key('simple_home_call_emergency'),
              style: FilledButton.styleFrom(
                backgroundColor: context.palette.danger,
                foregroundColor: AppTheme.dangerForeground(context.palette),
              ),
              // Known in milliseconds; until then the number could be wrong.
              onPressed: country.isLoading
                  ? null
                  : () => PlaceLaunchActions.call(
                      context, Uri(scheme: 'tel', path: number),
                      onFailed: () =>
                          _showProblem(context, l10n.couldntOpenDialler)),
              icon: const Icon(Icons.emergency_outlined),
              label: Text(l10n.simpleHomeCallEmergency(number)),
            ),
            const SizedBox(height: 16),
            if (contacts.isLoading && !contacts.hasValue)
              const Center(child: CircularProgressIndicator())
            // Failed to load is not "no contacts": don't tell a rider who
            // has some to add one.
            else if (contacts.hasError && !contacts.hasValue) ...[
              Text(l10n.simpleHomeContactsFailed,
                  key: const Key('simple_home_contacts_failed')),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                key: const Key('simple_home_contacts_retry'),
                onPressed: () => ref.invalidate(myEmergencyContactsProvider),
                icon: const Icon(Icons.refresh),
                label: Text(l10n.retry),
              ),
            ] else if (list.isEmpty) ...[
              Text(l10n.simpleHomeNoContacts),
              const SizedBox(height: 12),
              FilledButton.icon(
                key: const Key('simple_home_add_contact'),
                // Settings' own add dialog, same repository; the sheet stays
                // open and shows Call once the contact is saved.
                onPressed: () => SettingsEmergencyContactsSection.showAddDialog(
                    context, ref),
                icon: const Icon(Icons.person_add_alt),
                label: Text(l10n.simpleHomeAddContact),
              ),
            ] else
              for (final c in list) _ContactRow(contact: c),
          ],
        ),
      ),
    );
  }
}

/// A dialog, not a snackbar: a snackbar lands on the page under the sheet.
void _showProblem(BuildContext context, String message) {
  showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: Text(ctx.l10n.close),
        ),
      ],
    ),
  );
}

class _ContactRow extends ConsumerStatefulWidget {
  final EmergencyContactEntity contact;
  const _ContactRow({required this.contact});

  @override
  ConsumerState<_ContactRow> createState() => _ContactRowState();
}

class _ContactRowState extends ConsumerState<_ContactRow> {
  /// True while waiting for the fix, which can take 15 s.
  bool _locating = false;

  EmergencyContactEntity get contact => widget.contact;

  Future<void> _sendLocation() async {
    final l10n = context.l10n;
    final Position pos;
    setState(() => _locating = true);
    try {
      pos = await ref.refresh(currentPositionProvider.future);
    } catch (e, st) {
      reportSilently(e, st, where: 'Simple help: location fix');
      if (mounted) _showProblem(context, l10n.simpleHomeLocationFailed);
      return;
    } finally {
      if (mounted) setState(() => _locating = false);
    }
    // With no fresh fix the provider hands back the last known one: say so,
    // or family goes to where the phone was hours ago.
    final age = DateTime.now().difference(pos.timestamp).inMinutes;
    var opened = false;
    try {
      opened = await launchUrl(locationSmsUri(
          contact.phone,
          pos.latitude,
          pos.longitude,
          isStaleFix(pos)
              ? (link) => l10n.simpleHomeLocationSmsStale('$age', link)
              : l10n.simpleHomeLocationSms));
    } catch (e, st) {
      reportSilently(e, st, where: 'Simple help: open SMS');
    }
    if (!opened && mounted) _showProblem(context, l10n.simpleHomeSmsFailed);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tel = telUri(contact.phone);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(contact.name, style: Theme.of(context).textTheme.titleMedium),
          LtrText(contact.phone),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (tel != null)
                FilledButton.icon(
                  key: Key('simple_home_call_${contact.id}'),
                  onPressed: () => PlaceLaunchActions.call(context, tel,
                      onFailed: () =>
                          _showProblem(context, l10n.couldntOpenDialler)),
                  icon: const Icon(Icons.call),
                  label: Text(l10n.call),
                ),
              OutlinedButton.icon(
                key: Key('simple_home_send_location_${contact.id}'),
                onPressed: _locating ? null : _sendLocation,
                icon: _locating
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.share_location),
                label: Text(l10n.simpleHomeSendLocation),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
