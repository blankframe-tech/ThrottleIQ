import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
// The service record's own font table: what it can really print.
// ignore: implementation_imports
import 'package:pdf/src/pdf/font/ttf_parser.dart';
import 'package:throttleiq/core/constants/country_currencies.dart';
import 'package:throttleiq/core/constants/country_time_zones.dart';
import 'package:throttleiq/core/utils/formatters/money.dart';
import 'package:throttleiq/features/maintenance/presentation/widgets/maintenance_format.dart';

void main() {
  test('every country has one currency', () {
    final countries =
        currencyCountries.values.expand((v) => v.split(' ')).toList();
    expect(countries.toSet(), countryTimeZones.keys.toSet());
    expect(countries.length, countries.toSet().length);
    expect(currencyOfCountry('PH'), 'PHP');
    expect(currencyOfCountry('ES'), 'EUR');
    expect(currencyOfCountry(null), isNull);
  });

  test('taka reads as it always did on each screen', () {
    expect(money(1200, 'BDT'), '৳1200');
    expect(money(8.4, 'BDT'), '৳8.4');
    expect(money(17.5, 'BDT'), '৳18');
    expect(money(1200, 'BDT', taka: groupThousands), '৳1,200');
    expect(moneyRate(2.6, 'BDT'), '৳2.60');
    expect(moneyForPdf(1500, 'BDT'), '৳1500');
  });

  test('other currencies keep their usual decimals', () {
    expect(money(17.5, 'EUR'), '€17.50');
    expect(money(1200, 'PHP', taka: groupThousands), '₱1,200');
    expect(money(1234.6, 'JPY'), '¥1,235');
    expect(money(50000, 'IDR'), 'Rp 50,000');
    expect(money(1.255, 'KWD'), 'KWD 1.255');
    expect(money(500, 'SEK'), 'kr 500');
    expect(moneyRate(0.043, 'EUR'), '€0.04');
    expect(moneyRate(1250, 'IDR'), 'Rp 1,250');
  });

  test('a comma in a pump price, by what a litre costs', () {
    for (final c in ['EUR', 'BRL', 'BDT']) {
      expect(pumpPriceDecimalComma(c), isTrue, reason: c);
    }
    for (final c in ['KRW', 'IDR', 'VND', 'NGN']) {
      expect(pumpPriceDecimalComma(c), isFalse, reason: c);
    }
  });

  test('a form field gets back what was typed', () {
    expect(moneyInput(8.75, 'BDT'), '8.75');
    expect(moneyInput(1200, 'BDT'), '1200');
    expect(moneyInput(17.5, 'EUR'), '17.5');
    expect(moneyInput(100, 'EUR'), '100');
    expect(moneyInput(0, 'EUR'), '0');
    expect(moneyInput(0.085, 'KWD'), '0.085');
  });

  test('the PDF font can print every currency', () {
    final font = TtfParser(File('assets/fonts/NotoSansBengali-Variable.ttf')
        .readAsBytesSync()
        .buffer
        .asByteData());
    for (final c in currencyCountries.keys) {
      final missing = moneyForPdf(1234.5, c)
          .runes
          .where((r) => (font.charToGlyphIndexMap[r] ?? 0) == 0);
      expect(missing, isEmpty, reason: c);
    }
    expect(moneyForPdf(500, 'PHP'), 'PHP 500');
    expect(moneyForPdf(17.5, 'EUR'), '€17.50');
  });
}
