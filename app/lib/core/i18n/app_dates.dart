import 'dart:ui';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';

import '../../l10n/app_localizations.dart';

/// Loads month and day names for every app language, at once and only the first
/// time. `MaterialApp` does the same; a notification may come before it.
final _dateNames =
    GlobalMaterialLocalizations.delegate.load(const Locale('en'));

/// Dates in the app's language, always with Western digits (see
/// `numeric_locale.dart`). English keeps the day first: "8 Oct 2026".
extension AppDates on AppLocalizations {
  bool get _english => localeName == 'en';

  String _format(DateTime d, DateFormat Function(String locale) format,
      [String? locale]) {
    _dateNames;
    return (format(locale ?? localeName)..useNativeDigits = false).format(d);
  }

  /// "8 Oct", "8. Okt."
  String shortDate(DateTime d) =>
      _format(d, (l) => _english ? DateFormat('d MMM', l) : DateFormat.MMMd(l));

  /// "8 Oct 2026", "8. Okt. 2026"
  String longDate(DateTime d) => _format(
      d, (l) => _english ? DateFormat('d MMM y', l) : DateFormat.yMMMd(l));

  /// "Oct"
  String shortMonth(DateTime d) => _format(d, DateFormat.MMM);

  /// "Oct 2026"
  String monthYear(DateTime d) => _format(d, DateFormat.yMMM);

  /// "October 2026"
  String fullMonthYear(DateTime d) => _format(d, DateFormat.yMMMM);

  /// "Thu"
  String shortWeekday(DateTime d) => _format(d, DateFormat.E);

  /// "T", for narrow chart labels.
  String weekdayLetter(DateTime d) => _format(d, (l) => DateFormat('ccccc', l));

  /// "5:05 PM", "17:05". Urdu's own markers are a bare "a" and "p", so it
  /// keeps AM and PM.
  String clockTime(DateTime d) =>
      _format(d, DateFormat.jm, localeName == 'ur' ? 'en' : null);
}
