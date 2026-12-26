/// The number to dial for an injured rider in each country (ISO 3166 code):
/// the ambulance, or the all-services number where it covers ambulances. Each
/// was checked against a government source on 2026-12-26.
///
/// A country that isn't listed gets 112: the right number in much of the world,
/// and one that mobile networks pass on to the local emergency service.
const _countriesByNumber = <String, String>{
  '911': 
      'AG AI AR AS AW BM BQ BS BZ CA CR DO EC FJ GU HN KN KY LC MP MS MX '
      'PA PR PW SV TC TO TV US UY VC VE VG VI WS',
  '999': 'CK DM FK GB GG GI IM JE',
  '111': 'NR NZ PG SB',
  '144': 'AT CH LI',
  '103': 'BY UA',
  '116': 'AD HT',
  '118': 'IT SM',
  '15': 'NC PF',
  '194': 'MK RS',
  '912': 'CW SX',
  '000': 'AU',
  '104': 'CU',
  '106': 'PE',
  '113': 'NO',
  '115': 'SR',
  '122': 'GT',
  '123': 'CO',
  '124': 'BA',
  '127': 'AL',
  '131': 'CL',
  '192': 'BR',
  '511': 'BB',
  '811': 'TT',
  '913': 'GY',
  '994': 'KI',
};

/// The emergency number in [country].
String emergencyNumberIn(String country) {
  for (final MapEntry(:key, :value) in _countriesByNumber.entries) {
    if (value.split(' ').contains(country)) return key;
  }
  return '112';
}
