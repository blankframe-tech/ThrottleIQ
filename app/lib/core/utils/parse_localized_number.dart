import 'dart:ui';

import 'package:intl/intl.dart';

/// The zero of each digit block the app's keyboards can type: Arabic-Indic,
/// Urdu, Devanagari, Bangla, Tamil, Telugu and Thai.
const _zeros = [0x0660, 0x06F0, 0x0966, 0x09E6, 0x0BE6, 0x0C66, 0x0E50];

/// The characters a number field lets through; [parseLocalizedNumber]
/// validates them.
final RegExp numberInputCharacters = RegExp('[0-9.,${[
  for (final z in _zeros)
    '${String.fromCharCode(z)}-${String.fromCharCode(z + 9)}'
].join()}]');

/// Shared numeric-input parser (issues §101.R4).
///
/// Riders type their own keyboard's digits, '12,000' / '1,20,000' style
/// grouping, and European '1.234,56' / '1.234.567'. A comma is a thousands
/// separator when the grouping is well formed and a decimal point when it is
/// the only comma ('12,5'). A single '12.000' is 12; see
/// [parseLocalizedDistance]. Anything not finite, or outside [min]/[max], is
/// null.
final RegExp _grouped = RegExp(r'^\d{1,3}(,\d{2,3})*,\d{3}(\.\d+)?$');
final RegExp _dotGrouped = RegExp(r'^\d{1,3}((\.\d{3})+,\d+|(\.\d{3}){2,})$');
final RegExp _oneDotGroup = RegExp(r'^[1-9]\d{0,2}\.\d{3}$');
final RegExp _plain = RegExp(r'^\d+(\.\d+)?$');

/// [decimalComma] is for a field that never runs to thousands (litres, a pump
/// price in euros): '1,659' is 1.659 there.
double? parseLocalizedNumber(String value,
        {double? min, double? max, bool decimalComma = false}) =>
    _parse(value, min: min, max: max, decimalComma: decimalComma);

/// [parseLocalizedNumber] for odometers and distances: '12.000' is twelve
/// thousand to a rider whose [language] writes it so.
double? parseLocalizedDistance(String value, String language,
        {double? min, double? max}) =>
    _parse(value,
        min: min,
        max: max,
        dotGroups: dotGroupsThousands(
            language, PlatformDispatcher.instance.locale.countryCode));

/// Whether '12.000' means twelve thousand in [language], as written in the
/// phone's [region]: yes in Germany, no in Switzerland or Mexico.
bool dotGroupsThousands(String language, String? region) {
  // intl knows few Spanish-speaking countries and gives the rest Spain's dots.
  if (language == 'es') {
    return const {null, 'ES', 'AR', 'BO', 'CL', 'CO', 'EC', 'PY', 'UY', 'VE'}
        .contains(region);
  }
  final locale = Intl.verifiedLocale(
      region == null ? language : '${language}_$region',
      NumberFormat.localeExists,
      onFailure: (_) => 'en');
  return NumberFormat.decimalPattern(locale).symbols.GROUP_SEP == '.';
}

double? _parse(String value,
    {double? min,
    double? max,
    bool dotGroups = false,
    bool decimalComma = false}) {
  final buf = StringBuffer();
  for (final c in value.trim().runes) {
    final zero = _zeros.where((z) => c >= z && c <= z + 9).firstOrNull;
    if (zero != null) {
      buf.writeCharCode(0x30 + (c - zero));
    } else if (c == 0x20 || c == 0x5F || c == 0xA0) {
      continue; // spaces and underscores are ignored
    } else {
      buf.writeCharCode(c);
    }
  }
  var s = buf.toString();
  if (s.isEmpty) return null;
  var negative = false;
  if (s.startsWith('-')) {
    negative = true;
    s = s.substring(1);
  }
  final oneComma = !s.contains('.') && ','.allMatches(s).length == 1;
  if (_grouped.hasMatch(s) && !(decimalComma && oneComma)) {
    s = s.replaceAll(',', '');
  } else if (_dotGrouped.hasMatch(s) ||
      (dotGroups && _oneDotGroup.hasMatch(s))) {
    s = s.replaceAll('.', '').replaceAll(',', '.');
  } else if (oneComma) {
    s = s.replaceAll(',', '.');
  }
  if (!_plain.hasMatch(s)) return null;
  final parsed = double.tryParse(s);
  if (parsed == null || !parsed.isFinite) return null;
  final n = negative ? -parsed : parsed;
  if (min != null && n < min) return null;
  if (max != null && n > max) return null;
  return n;
}

/// Whole numbers only: '12.5' is null, '12.0' is 12.
int? parseLocalizedInt(String value, {int? min, int? max}) {
  final n =
      parseLocalizedNumber(value, min: min?.toDouble(), max: max?.toDouble());
  if (n == null || n != n.truncateToDouble() || n.abs() > 9e15) return null;
  return n.toInt();
}
