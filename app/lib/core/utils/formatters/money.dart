import 'dart:math' as math;

import 'package:intl/intl.dart';

import '../../../features/maintenance/presentation/widgets/maintenance_format.dart';
import '../../i18n/numeric_locale.dart';

/// Every install's currency until [loadCurrency] says otherwise.
const kTaka = 'BDT';

/// Where `intl` has no symbol, an outdated one, or one word for several
/// currencies ("din", "Rial").
const _symbols = {
  'AED': 'AED',
  'AZN': 'AZN',
  'BHD': 'BHD',
  'BYN': 'Br',
  'CVE': 'Esc',
  'DZD': 'DA',
  'GHS': 'GH₵',
  'HTG': 'G',
  'IQD': 'IQD',
  'IRR': 'IRR',
  'JOD': 'JOD',
  'KWD': 'KWD',
  'LSL': 'M',
  'LYD': 'LYD',
  'MAD': 'DH',
  'MKD': 'MKD',
  'OMR': 'OMR',
  'PGK': 'K',
  'QAR': 'QAR',
  'SAR': 'SAR',
  'SLE': 'Le',
  'SYP': 'SYP',
  'SZL': 'E',
  'TND': 'DT',
  'TRY': '₺',
  'UGX': 'USh',
  'VES': 'Bs',
  'VUV': 'VT',
  'WST': r'WS$',
  'XCG': 'Cg',
  'YER': 'YER',
  'ZMW': 'K',
};

/// Two decimals by the standard, but no coins that small in daily use.
const _wholeOnly = {
  'AMD', 'COP', 'CRC', 'HUF', 'IDR', 'KHR', 'MNT', 'TZS', 'UZS', //
};

/// Has decimals, but a litre of fuel can cost over a thousand.
const _thousandsPerLitre = {'ARS', 'CDF', 'MWK', 'NGN', 'SDG', 'SSP'};

/// Whether '1,659' typed as a price per litre means 1.659 (euros), not one
/// thousand six hundred and fifty-nine (won).
bool pumpPriceDecimalComma(String currency) =>
    currencyDecimals(currency) > 0 && !_thousandsPerLitre.contains(currency);

/// "৳", "₱", "kr".
String currencySymbol(String currency) =>
    _symbols[currency] ??
    NumberFormat.simpleCurrency(locale: kNumericLocale, name: currency)
        .currencySymbol;

/// The currency's usual decimals: 2 for EUR, 0 for JPY, 3 for KWD.
int currencyDecimals(String currency) => _wholeOnly.contains(currency)
    ? 0
    : NumberFormat.simpleCurrency(locale: kNumericLocale, name: currency)
            .decimalDigits ??
        2;

String _digits(double amount, int decimals) =>
    NumberFormat.decimalPatternDigits(
            locale: kNumericLocale, decimalDigits: decimals)
        .format(amount)
        .replaceFirst(RegExp(r'\.0+$'), '');

String _withSymbol(String symbol, String number) =>
    RegExp(r'[\p{L}.]$', unicode: true).hasMatch(symbol)
        ? '$symbol $number'
        : '$symbol$number';

/// An amount as the rider reads it: `৳1,200`, `₱17.50`, `kr 500`.
///
/// Taka drops decimals, in a slightly different way from screen to screen:
/// [taka] is that screen's way. Every other currency reads the same everywhere.
String money(double amount, String currency,
        {String Function(double) taka = formatTaka}) =>
    _withSymbol(
        currencySymbol(currency), moneyNumber(amount, currency, taka: taka));

/// [money] without the symbol, for a column whose heading has it.
String moneyNumber(double amount, String currency,
        {String Function(double) taka = formatTaka}) =>
    currency == kTaka
        ? taka(amount)
        : _digits(amount, currencyDecimals(currency));

/// A cost per km or mile, which is small: at least two decimals below 100.
String moneyRate(double rate, String currency,
        {String Function(double) taka = formatTakaRate}) =>
    _withSymbol(
        currencySymbol(currency), moneyRateNumber(rate, currency, taka: taka));

String moneyRateNumber(double rate, String currency,
        {String Function(double) taka = formatTakaRate}) =>
    currency == kTaka
        ? taka(rate)
        : rate >= 100
            ? _digits(rate, 0)
            : rate.toStringAsFixed(rateDecimals(currency));

int rateDecimals(String currency) => math.max(2, currencyDecimals(currency));

/// [money] for a PDF. Its font (Noto Sans Bengali) has no ₱ ₫ ฿ ₦ ₺ and
/// prints an empty box, so those read `PHP 500`.
String moneyForPdf(double amount, String currency,
        {String Function(double) taka = formatTaka}) =>
    _withSymbol(
        RegExp(r'^[ -\u017F€₹৳]+$').hasMatch(currencySymbol(currency))
            ? currencySymbol(currency)
            : currency,
        moneyNumber(amount, currency, taka: taka));

/// A saved amount put back into a form field. The decimals stay, or saving
/// the form again would lose them.
String moneyInput(double amount, String currency) => amount
    .toStringAsFixed(rateDecimals(currency))
    .replaceFirst(RegExp(r'\.?0+$'), '');
