import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/utils/parse_localized_number.dart';

void main() {
  group('parseLocalizedNumber', () {
    test('Bangla digits', () {
      expect(parseLocalizedNumber('১২৩৪৫'), 12345);
      expect(parseLocalizedInt('১২৩৪৫'), 12345);
    });
    test("other keyboards' digits", () {
      for (final s in ['١٢٣٤٥', '۱۲۳۴۵', '१२३४५', '௧௨௩௪௫', '౧౨౩౪౫', '๑๒๓๔๕']) {
        expect(parseLocalizedNumber(s), 12345, reason: s);
        expect(numberInputCharacters.allMatches(s).length, 5, reason: s);
      }
      expect(parseLocalizedNumber('१२,०००'), 12000);
      expect(numberInputCharacters.hasMatch('a'), isFalse);
    });
    test('European grouping', () {
      expect(parseLocalizedNumber('1.234,56'), 1234.56);
      expect(parseLocalizedNumber('1.234.567'), 1234567);
      expect(parseLocalizedNumber('1.234.567,8'), 1234567.8);
      expect(parseLocalizedNumber('1.23,4'), isNull);
    });
    test('one dot group is thousands only in a distance, by language', () {
      expect(parseLocalizedNumber('12.500'), 12.5);
      expect(parseLocalizedDistance('12.500', 'de'), 12500);
      expect(parseLocalizedDistance('12.500', 'de', max: 12000), isNull);
      expect(parseLocalizedDistance('12.5', 'de'), 12.5);
      expect(parseLocalizedDistance('0.500', 'de'), 0.5);
      for (final l in ['en', 'bn']) {
        expect(parseLocalizedDistance('12.500', l), 12.5, reason: l);
      }
    });
    test('the phone region corrects the language', () {
      expect(dotGroupsThousands('de', 'DE'), isTrue);
      expect(dotGroupsThousands('de', 'CH'), isFalse);
      expect(dotGroupsThousands('pt', 'BR'), isTrue);
      expect(dotGroupsThousands('id', 'ID'), isTrue);
      expect(dotGroupsThousands('es', 'ES'), isTrue);
      expect(dotGroupsThousands('es', 'AR'), isTrue);
      expect(dotGroupsThousands('es', 'MX'), isFalse);
      expect(dotGroupsThousands('es', 'PE'), isFalse);
      expect(dotGroupsThousands('en', 'DE'), isFalse);
      expect(dotGroupsThousands('bn', 'BD'), isFalse);
    });
    test('grouping commas', () {
      expect(parseLocalizedNumber('12,000'), 12000);
      expect(parseLocalizedNumber('1,20,000'), 120000);
      expect(parseLocalizedNumber('1,234,567.5'), 1234567.5);
      expect(parseLocalizedInt('12,000'), 12000);
    });
    test('decimal comma', () {
      expect(parseLocalizedNumber('12,5'), 12.5);
      expect(parseLocalizedNumber('12.5'), 12.5);
    });
    test('a lone comma is a decimal point where thousands never occur', () {
      double? p(String s) => parseLocalizedNumber(s, decimalComma: true);
      expect(p('1,659'), 1.659);
      expect(p('7,543'), 7.543);
      expect(p('1.659'), 1.659);
      expect(p('1,234,567'), 1234567);
      expect(p('1,234.5'), 1234.5);
      expect(parseLocalizedNumber('1,659'), 1659);
    });
    test('rejects junk and non-finite', () {
      for (final s in [
        'NaN',
        'Infinity',
        '-Infinity',
        '',
        'abc',
        '-5x',
        'a5',
        '1,2,3',
        '1.2.3',
        '5.',
        '1e5'
      ]) {
        expect(parseLocalizedNumber(s), isNull, reason: s);
      }
    });
    test('min and max', () {
      expect(parseLocalizedNumber('-5'), -5);
      expect(parseLocalizedNumber('-5', min: 0), isNull);
      expect(parseLocalizedNumber('5', max: 4), isNull);
      expect(parseLocalizedInt('2000', min: 1900, max: 2030), 2000);
      expect(parseLocalizedInt('1800', min: 1900), isNull);
    });
    test('int rejects fractions', () {
      expect(parseLocalizedInt('12.5'), isNull);
      expect(parseLocalizedInt('12.0'), 12);
    });
  });
}
