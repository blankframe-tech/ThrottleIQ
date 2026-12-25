import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:throttleiq/core/i18n/greetings_l10n.dart';
import 'package:throttleiq/core/i18n/locale_provider.dart';
import 'package:throttleiq/core/pdf/pdf_text.dart';
import 'package:throttleiq/core/utils/greetings.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

/// The same guards `arb_parity_test.dart` has for Bangla, for the languages
/// added after it.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Map<String, dynamic> readArb(String lang) =>
      json.decode(File('lib/l10n/app_$lang.arb').readAsStringSync())
          as Map<String, dynamic>;
  Map<String, String> messages(String lang) => {
        for (final e in readArb(lang).entries)
          if (!e.key.startsWith('@')) e.key: e.value as String,
      };
  final en = messages('en');
  final placeholder = RegExp(r'\{(\w+)(?=[,}])');
  // ICU keywords like `other{km}` hold plain words in braces, so only names the
  // English template uses count.
  Set<String> args(String s) =>
      placeholder.allMatches(s).map((m) => m.group(1)!).toSet();

  for (final lang in [
    for (final l in appSupportedLocales)
      if (l.languageCode != 'en' && l.languageCode != 'bn') l.languageCode
  ]) {
    group(lang, () {
      final t = messages(lang);
      final l10n = lookupAppLocalizations(Locale(lang));

      test('has every key, none extra, none blank', () {
        expect(readArb(lang)['@@locale'], lang);
        expect(en.keys.toSet().difference(t.keys.toSet()), isEmpty);
        expect(t.keys.toSet().difference(en.keys.toSet()), isEmpty);
        expect(t.keys.where((k) => t[k]!.trim().isEmpty), isEmpty);
      });

      test('keeps every placeholder', () {
        for (final k in en.keys) {
          final want = args(en[k]!);
          expect(args(t[k]!).containsAll(want), isTrue, reason: k);
        }
      });

      test('uses Western digits (numeric_locale.dart)', () {
        final other =
            RegExp('[\u0660-\u0669\u06F0-\u06F9\u0966-\u096F\u0BE6-\u0BEF'
                '\u0C66-\u0C6F\u0E50-\u0E59\uFF10-\uFF19]');
        expect(t.keys.where((k) => other.hasMatch(t[k]!)), isEmpty);
      });

      test('is translated, not English echoed back', () {
        // Names, units and loanwords are the same; whole sentences never are.
        final echoed = [
          for (final k in en.keys)
            if (t[k] == en[k] &&
                !en[k]!.contains(', plural,') &&
                en[k]!.split(' ').length > 5)
              k
        ];
        expect(echoed, isEmpty);
      });

      test('money stays in taka', () {
        expect(
            en.keys.where((k) => en[k]!.contains('৳') && !t[k]!.contains('৳')),
            isEmpty);
      });

      test('greetings keep the name slot where English has one', () {
        final english = lookupAppLocalizations(const Locale('en'));
        for (final bucket in GreetingBucket.values) {
          for (var i = 0; i < 5; i++) {
            final g = (bucket: bucket, index: i);
            expect(resolveGreeting(g, l10n, name: 'Sam').usesName,
                resolveGreeting(g, english, name: 'Sam').usesName,
                reason: '$bucket $i');
          }
        }
      });

      // The app neither detects crashes nor contacts anyone: a translation that
      // loses the "not" is a safety claim.
      test('safety copy keeps its "not"', () {
        final not = RegExp(
            switch (lang) {
              'es' => r'\bno\b',
              'hi' => 'नहीं',
              'id' => r'\b(tidak|belum|nggak|gak)\b',
              'ja' => 'ません|ない',
              'de' => r'\b(nicht|kein|keine|keinen|niemand|niemanden)\b',
              'fr' => r"\b(ne|n')\b|\bn'",
              'it' => r'\bnon\b',
              'ne' => 'दैन|छैन|सक्दैन|गर्दैन',
              'nl' => r'\b(niet|geen|niemand)\b',
              'pt' => r'\b(não|ninguém)\b',
              'sv' => r'\b(inte|ingen|inga)\b',
              'ta' => 'இல்லை|ாது',
              'te' => 'లేదు|దు',
              'th' => 'ไม่',
              'ur' => 'نہیں|نہ ',
              'vi' => 'không|chưa',
              _ => throw StateError('add the word for "not" in $lang'),
            },
            caseSensitive: false);
        for (final s in [
          l10n.tourCockpitSafetyBody,
          l10n.emergencyContactsDescription,
          l10n.okEmergencyContactsWill,
          l10n.notifCrashBody(60),
        ]) {
          expect(s, matches(not));
        }
      });

      test('the delete-account dialog keeps the 30-day manual deletion', () {
        expect(l10n.deleteAccountExplain, contains('30'));
        expect(l10n.deleteAccountExplain, contains('hello@blankframe.tech'));
      });
    });
  }

  test('PDF text: scripts the bundled font can not set are drawn as images',
      () async {
    final font = FontLoader('NotoSansBengali')
      ..addFont(rootBundle.load('assets/fonts/NotoSansBengali-Variable.ttf'));
    await font.load();
    for (final s in [
      'सर्विस रिकॉर्ड', '整備記録', 'サービス', 'سروس ریکارڈ', //
      'சர்வீஸ்', 'సర్వీస్', 'ประวัติ', 'Bảo dưỡng',
    ]) {
      expect((await pdfText(s, maxWidth: 200))(), isA<pw.Image>(), reason: s);
    }
    expect(
        (await pdfText('Año · Größe · ৳850', maxWidth: 200))(), isA<pw.Text>());
  });
}
