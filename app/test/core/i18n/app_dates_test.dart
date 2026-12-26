import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/i18n/app_dates.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

// No MaterialApp and no initializeDateFormatting: a notification or the
// home-screen widget formats dates before either has run.
void main() {
  final d = DateTime(2026, 10, 8, 17, 5); // a Thursday
  AppLocalizations l(String code) => lookupAppLocalizations(Locale(code));

  test('English reads as it always did', () {
    final en = l('en');
    expect(en.shortDate(d), '8 Oct');
    expect(en.longDate(d), '8 Oct 2026');
    expect(en.shortMonth(d), 'Oct');
    expect(en.monthYear(d), 'Oct 2026');
    expect(en.fullMonthYear(d), 'October 2026');
    expect(en.shortWeekday(d), 'Thu');
    expect(en.weekdayLetter(d), 'T');
    expect(en.clockTime(d), matches(r'^5:05\sPM$'));
  });

  test('other languages use their own names and order', () {
    expect(l('de').shortDate(d), '8. Okt.');
    expect(l('de').clockTime(d), '17:05');
    expect(l('bn').shortDate(d), '8 অক্টো');
    expect(l('bn').weekdayLetter(d), 'বৃ');
    expect(l('ja').longDate(d), '2026年10月8日');
    expect(l('ur').clockTime(d), l('en').clockTime(d));
  });

  test('every app language has its date names and keeps 0-9', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = lookupAppLocalizations(locale);
      final all = [
        l10n.shortDate(d),
        l10n.longDate(d),
        l10n.shortMonth(d),
        l10n.monthYear(d),
        l10n.fullMonthYear(d),
        l10n.shortWeekday(d),
        l10n.weekdayLetter(d),
        l10n.clockTime(d),
      ].join(' ');
      expect(all, contains('8'), reason: '$locale');
      expect(all, contains('2026'), reason: '$locale');
      expect(RegExp(r'(?![0-9])\p{Nd}', unicode: true).hasMatch(all), isFalse,
          reason: '$locale: $all');
    }
  });
}
