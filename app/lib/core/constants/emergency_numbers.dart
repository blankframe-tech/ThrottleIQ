/// The number to dial for an injured rider in each country (ISO 3166 code):
/// the ambulance, or the all-services number where it covers ambulances. Each
/// was checked against a government source on 2026-12-26.
///
/// A country that isn't listed gets 112: the right number in much of the world,
/// and one that mobile networks pass on to the local emergency service.
const _countriesByNumber = <String, String>{
  '911': 'AG AI AR AS AW BM BQ BS BZ CA CR DO EC FJ GU HN JO KN KY LC MP MS '
      'MX PA PH PR PW SV TC TO TV US UY VC VE VG VI WS',
  '999': 'BD BH CK DM FK GB GG GI HK IM JE KE MO MY QA SC SH SO UG',
  '103': 'AM AZ BY KG KZ MN TJ UA UZ',
  '119': 'ID JP KH KR TW',
  '111': 'NR NZ PG SB',
  '15': 'ML NC NE PF',
  '101': 'IL MR PS',
  '115': 'IR SR VN',
  '118': 'BJ IT SM',
  '144': 'AT CH LI',
  '912': 'CW RW SX',
  '102': 'MV NP',
  '110': 'SY TL',
  '116': 'AD HT',
  '123': 'CO EG',
  '192': 'BR MM',
  '194': 'MK RS',
  '997': 'BW SA',
  '998': 'AE MW',
  '000': 'AU',
  '003': 'TM',
  '1021': 'DZ',
  '104': 'CU',
  '106': 'PE',
  '1122': 'PK',
  '113': 'NO',
  '114': 'MU',
  '117': 'MG',
  '1195': 'LA',
  '120': 'CN',
  '122': 'GT',
  '124': 'BA',
  '127': 'AL',
  '130': 'CV',
  '131': 'CL',
  '140': 'LB',
  '1415': 'LY',
  '150': 'MA',
  '1515': 'SN',
  '1669': 'TH',
  '185': 'CI',
  '190': 'TN',
  '1990': 'LK',
  '511': 'BB',
  '811': 'TT',
  '913': 'GY',
  '977': 'SZ',
  '991': 'BN',
  '994': 'KI',
  '995': 'SG',
  '9999': 'OM',
};

/// The emergency number in [country].
String emergencyNumberIn(String country) {
  for (final MapEntry(:key, :value) in _countriesByNumber.entries) {
    if (value.split(' ').contains(country)) return key;
  }
  return '112';
}
