/// Curated global brand → model list, powering the brand/model suggestions on
/// the Add/Edit Bike and onboarding "first bike" screens, plus country-aware
/// brand ordering for riders worldwide.
///
/// Suggestions only, never a restriction: both fields stay plain free-text
/// (via `Autocomplete`'s own text field), so a rider can always type a
/// brand or model that isn't listed here — that's the "or added custom"
/// half of the picker. This just makes the common case (one of the popular
/// brands/models sold in the rider's country) a couple of taps instead of
/// typing it out.
///
/// Yamaha's FZ-S/FZS line is listed as a single canonical `FZS` model, not
/// `FZS-Fi V3`/`FZ-S V2`/etc. — matching `normalizeModelFamily` in
/// `slugify.dart`, which already merges every generation into one forum.
/// Suggesting the canonical name up front means fewer riders type a
/// version-specific name that has to be normalized later.
const Map<String, List<String>> bikeCatalog = {
  // ── Japanese Big Four (global + regional) ──────────────────────────────────
  'Yamaha': [
    'FZS',
    'MT-15',
    'R15',
    'YZF-R3',
    'Saluto 125',
    'Fazer',
    'Ray ZR',
    'MT-03',
    'MT-07',
    'MT-09',
    'MT-10',
    'MT-125',
    'R125',
    'YZF-R1',
    'YZF-R6',
    'YZF-R7',
    'XSR 155',
    'XSR700',
    'XSR900',
    'Tenere 700',
    'Tracer 9',
    'NMAX 155',
    'Aerox 155',
    'XMAX 300',
    'TMAX 560',
    'Bolt R-Spec',
    'WR250R',
    'YZ250F',
  ],
  'Honda': [
    'CB Shine 125',
    'CB150R Streetfire',
    'X-Blade 160',
    'CBR250RR',
    'Livo',
    'SP 125',
    'Hornet 2.0',
    'Activa 6G',
    'Dio',
    'CB350',
    'CB300R',
    'CB500F',
    'CB500X',
    'NX500',
    'CB650R',
    'CBR500R',
    'CBR650R',
    'CBR600RR',
    'CBR1000RR-R',
    'CB1000R',
    'Rebel 500',
    'Rebel 1100',
    'Africa Twin',
    'Transalp 750',
    'NC750X',
    'PCX 160',
    'ADV 160',
    'Forza 350',
    'Vario 160',
    'BeAT 110',
    'Wave 110i',
    'Super Cub C125',
    'Grom',
    'CRF300L',
    'Gold Wing',
  ],
  'Suzuki': [
    'Gixxer 155',
    'Gixxer SF 155',
    'GSX-R150',
    'Hayate EP',
    'Gixxer 250',
    'Gixxer SF 250',
    'Access 125',
    'Burgman Street',
    'Burgman 400',
    'V-Strom 250 SX',
    'V-Strom 650',
    'V-Strom 800DE',
    'V-Strom 1050',
    'SV650',
    'GSX-8S',
    'GSX-8R',
    'GSX-S750',
    'GSX-S1000',
    'GSX-R600',
    'GSX-R750',
    'GSX-R1000',
    'Hayabusa',
    'DR-Z400S',
  ],
  'Kawasaki': [
    'Ninja 300',
    'Z400',
    'Ninja 125',
    'Ninja 250',
    'Ninja 400',
    'Ninja 500',
    'Ninja 650',
    'Ninja ZX-4RR',
    'Ninja ZX-6R',
    'Ninja ZX-10R',
    'Ninja H2',
    'Z125',
    'Z500',
    'Z650',
    'Z900',
    'Z H2',
    'Z900RS',
    'Versys-X 300',
    'Versys 650',
    'Versys 1000',
    'Vulcan S',
    'Eliminator 500',
    'KLR 650',
    'W175',
    'W800',
  ],

  // ── South Asia / Global ────────────────────────────────────────────────────
  'Royal Enfield': [
    'Classic 350',
    'Bullet 350',
    'Meteor 350',
    'Hunter 350',
    'Himalayan 411',
    'Himalayan 450',
    'Scram 411',
    'Guerrilla 450',
    'Interceptor 650',
    'Continental GT 650',
    'Super Meteor 650',
    'Shotgun 650',
    'Bear 650',
  ],
  'Bajaj': [
    'Pulsar 150',
    'Pulsar NS160',
    'Discover 125',
    'CT 100',
    'Platina',
    'Pulsar 125',
    'Pulsar N160',
    'Pulsar NS200',
    'Pulsar RS200',
    'Pulsar N250',
    'Pulsar NS400Z',
    'Dominar 250',
    'Dominar 400',
    'Avenger 220',
    'Chetak',
  ],
  'TVS': [
    'Apache RTR 160 4V',
    'Apache RTR 165RP',
    'Metro Plus 100',
    'Raider 125',
    'Apache RTR 160 2V',
    'Apache RTR 200 4V',
    'Apache RR 310',
    'Apache RTR 310',
    'Ronin 225',
    'Ntorq 125',
    'Jupiter 125',
    'iQube',
  ],
  'Hero': [
    'Splendor Plus',
    'Hunk 150R',
    'Glamour',
    'HF Deluxe',
    'Passion Pro',
    'Xtreme 125R',
    'Xtreme 160R',
    'Karizma XMR',
    'Xpulse 200 4V',
    'Mavrick 440',
    'Destini 125',
  ],
  'KTM': [
    'Duke 200',
    'Duke 250',
    'RC 390',
    'Duke 125',
    'Duke 390',
    '790 Duke',
    '890 Duke R',
    '990 Duke',
    '1390 Super Duke R',
    'RC 125',
    'RC 200',
    '250 Adventure',
    '390 Adventure',
    '790 Adventure',
    '890 Adventure',
    '1290 Super Adventure',
    '300 EXC',
  ],
  'Jawa': ['Jawa 42', '42 Bobber', 'Perak', 'Jawa 350'],
  'Yezdi': ['Yezdi Roadster', 'Yezdi Scrambler', 'Yezdi Adventure'],
  'Runner': ['Turbo 100', 'Bullet 150', 'Knight Rider', 'Bolt 165R'],
  'Walton': ['Fizor 125', 'Raptor 150', 'Takoyon 150'],

  // ── UK & Europe ────────────────────────────────────────────────────────────
  'BMW': [
    'G 310 R',
    'G 310 GS',
    'F 750 GS',
    'F 800 GS',
    'F 850 GS',
    'F 900 R',
    'F 900 XR',
    'F 900 GS',
    'R 1250 GS',
    'R 1300 GS',
    'R nineT',
    'R 12',
    'S 1000 R',
    'S 1000 RR',
    'S 1000 XR',
    'M 1000 RR',
    'K 1600 GT',
    'C 400 GT',
    'CE 04',
  ],
  'Ducati': [
    'Monster 937',
    'Monster 821',
    'Panigale V2',
    'Panigale V4',
    'Streetfighter V2',
    'Streetfighter V4',
    'Multistrada V2',
    'Multistrada V4',
    'Scrambler Icon',
    'Scrambler Desert Sled',
    'Hypermotard 950',
    'Diavel V4',
    'SuperSport 950',
    'DesertX',
  ],
  'Triumph': [
    'Speed 400',
    'Scrambler 400 X',
    'Trident 660',
    'Tiger Sport 660',
    'Daytona 660',
    'Street Triple 765',
    'Speed Triple 1200',
    'Tiger 900',
    'Tiger 1200',
    'Bonneville T100',
    'Bonneville T120',
    'Bonneville Bobber',
    'Speed Twin 900',
    'Speed Twin 1200',
    'Scrambler 900',
    'Scrambler 1200',
    'Rocket 3',
  ],
  'Aprilia': [
    'RS 125',
    'RS 457',
    'RS 660',
    'Tuono 457',
    'Tuono 660',
    'Tuono V4',
    'RSV4',
    'Tuareg 660',
    'SR GT 125',
    'SR 160',
  ],
  'Husqvarna': [
    'Svartpilen 125',
    'Svartpilen 250',
    'Svartpilen 401',
    'Vitpilen 401',
    'Svartpilen 801',
    'Norden 901',
    '701 Supermoto',
    '701 Enduro',
    'TE 300',
    'FE 350',
  ],
  'Moto Guzzi': [
    'V7 Stone',
    'V7 Special',
    'V85 TT',
    'V9 Bobber',
    'V100 Mandello',
    'Stelvio',
  ],
  'MV Agusta': [
    'Brutale 800',
    'Dragster 800',
    'F3 800',
    'Superveloce 800',
    'Turismo Veloce 800',
    'Enduro Veloce',
  ],
  'Vespa': [
    'Primavera 125',
    'Primavera 150',
    'Sprint 150',
    'GTS 125',
    'GTS 300',
    'LX 125',
    'SXL 125',
    'VXL 150',
  ],
  'Piaggio': [
    'Liberty 125',
    'Medley 125',
    'Beverly 300',
    'Beverly 400',
    'MP3 300',
    'MP3 530',
  ],
  'Benelli': [
    'TNT 150i',
    'TNT 300',
    '302S',
    '502C',
    'Leoncino 250',
    'Leoncino 500',
    'Leoncino 800',
    'TRK 251',
    'TRK 502',
    'TRK 702',
    'Imperiale 400',
  ],
  'Norton': ['Commando 961', 'V4SV', 'V4CR'],
  'Zontes': ['125-U', '155-U', '310-R', '310-T', '350-T', '350-D', '350-GK'],
  'GasGas': ['SM 700', 'ES 700', 'EC 300'],

  // ── North America ──────────────────────────────────────────────────────────
  'Harley-Davidson': [
    'Iron 883',
    'Forty-Eight',
    'Nightster',
    'Sportster S',
    'Street Bob',
    'Low Rider S',
    'Low Rider ST',
    'Fat Boy',
    'Heritage Classic',
    'Breakout 117',
    'Road King',
    'Street Glide',
    'Road Glide',
    'Pan America 1250',
    'X440',
  ],
  'Indian': [
    'Scout Bobber',
    'Scout Sixty',
    'Scout Classic',
    'Sport Chief',
    'Super Chief',
    'Chief Dark Horse',
    'Chieftain',
    'Roadmaster',
    'Springfield',
    'Challenger',
    'Pursuit',
    'FTR 1200',
  ],
  'Zero': ['Zero S', 'Zero SR', 'SR/F', 'SR/S', 'Zero DS', 'DSR/X', 'FXE'],
  'Can-Am': [
    'Ryker',
    'Ryker Rally',
    'Spyder F3',
    'Spyder RT',
    'Pulse',
    'Origin',
  ],

  // ── Taiwan / China / Global ────────────────────────────────────────────────
  'CF Moto': [
    'SR 250',
    'SR 300',
    'CF Light 230 Dual',
    '250NK',
    '300NK',
    '300SR',
    '450NK',
    '450SR',
    '450SS',
    '450MT',
    '650NK',
    '650MT',
    '700CL-X',
    '800NK',
    '800MT',
  ],
  'SYM': [
    'Jet 14 125',
    'Jet X 150',
    'Symphony 125',
    'Fiddle 125',
    'Cruisym 300',
    'Maxsym TL 508',
    'NH-T 125',
    'VF3i 185',
  ],
  'Kymco': [
    'Agility 125',
    'Like 125',
    'People S 125',
    'X-Town 300',
    'Downtown 350',
    'AK 550',
    'Dink R 150',
  ],
  'Voge': ['300R', '300 Rally', '500DS', '525DSX', '650DSX', '900DSX'],
  'QJMotor': ['SRK 400', 'SRK 700', 'SRT 550', 'SRT 800', 'SRV 300'],
  'Lifan': ['KP100', 'KPR 150', 'KPT 200', 'KPV 150'],
};

const List<String> _bdBrands = [
  'Yamaha',
  'Honda',
  'Bajaj',
  'TVS',
  'Suzuki',
  'Hero',
  'Royal Enfield',
  'CF Moto',
  'KTM',
  'Kawasaki',
  'Runner',
  'Lifan',
  'Walton',
];

const List<String> _inBrands = [
  'Royal Enfield',
  'Hero',
  'Honda',
  'Bajaj',
  'TVS',
  'Yamaha',
  'Suzuki',
  'KTM',
  'Jawa',
  'Yezdi',
  'Kawasaki',
  'Triumph',
  'Harley-Davidson',
  'BMW',
  'Aprilia',
  'Benelli',
  'Husqvarna',
  'Vespa',
];

const List<String> _southAsiaBrands = [
  'Bajaj',
  'Honda',
  'Yamaha',
  'TVS',
  'Hero',
  'Royal Enfield',
  'Suzuki',
  'KTM',
  'CF Moto',
  'Benelli',
  'Jawa',
];

const List<String> _pkBrands = [
  'Honda',
  'Suzuki',
  'Yamaha',
  'Benelli',
  'Kawasaki',
  'CF Moto',
  'KTM',
  'BMW',
  'Lifan',
];

const List<String> _seaBrands = [
  'Honda',
  'Yamaha',
  'Kawasaki',
  'Suzuki',
  'Vespa',
  'Piaggio',
  'SYM',
  'Kymco',
  'KTM',
  'Ducati',
  'BMW',
  'Triumph',
  'Royal Enfield',
  'Benelli',
  'CF Moto',
  'Aprilia',
  'Harley-Davidson',
];

const List<String> _twBrands = [
  'SYM',
  'Kymco',
  'Yamaha',
  'Honda',
  'Vespa',
  'Suzuki',
  'Kawasaki',
  'Ducati',
  'BMW',
  'KTM',
  'Triumph',
];

const List<String> _jpBrands = [
  'Honda',
  'Yamaha',
  'Suzuki',
  'Kawasaki',
  'Harley-Davidson',
  'BMW',
  'Ducati',
  'Triumph',
  'KTM',
  'Vespa',
  'Aprilia',
  'Indian',
];

const List<String> _gbBrands = [
  'Triumph',
  'Honda',
  'Yamaha',
  'BMW',
  'Kawasaki',
  'Suzuki',
  'Ducati',
  'KTM',
  'Royal Enfield',
  'Harley-Davidson',
  'Aprilia',
  'Husqvarna',
  'Vespa',
  'Piaggio',
  'Norton',
  'MV Agusta',
  'Moto Guzzi',
  'Benelli',
  'Indian',
  'CF Moto',
];

const List<String> _itBrands = [
  'Ducati',
  'Vespa',
  'Piaggio',
  'Aprilia',
  'Moto Guzzi',
  'MV Agusta',
  'Benelli',
  'Honda',
  'Yamaha',
  'BMW',
  'KTM',
  'Kawasaki',
  'Suzuki',
  'Triumph',
  'Husqvarna',
];

const List<String> _dachBrands = [
  'BMW',
  'KTM',
  'Honda',
  'Yamaha',
  'Kawasaki',
  'Suzuki',
  'Ducati',
  'Triumph',
  'Husqvarna',
  'Aprilia',
  'Harley-Davidson',
  'Vespa',
  'Piaggio',
  'Moto Guzzi',
  'Royal Enfield',
  'CF Moto',
];

const List<String> _nordicBrands = [
  'Husqvarna',
  'BMW',
  'KTM',
  'Honda',
  'Yamaha',
  'Triumph',
  'Ducati',
  'Kawasaki',
  'Suzuki',
  'Harley-Davidson',
  'Aprilia',
  'Vespa',
];

const List<String> _euBrands = [
  'Honda',
  'Yamaha',
  'BMW',
  'KTM',
  'Ducati',
  'Triumph',
  'Kawasaki',
  'Suzuki',
  'Aprilia',
  'Vespa',
  'Piaggio',
  'Husqvarna',
  'Moto Guzzi',
  'Harley-Davidson',
  'Royal Enfield',
  'Benelli',
  'CF Moto',
  'MV Agusta',
];

const List<String> _naBrands = [
  'Harley-Davidson',
  'Honda',
  'Yamaha',
  'Kawasaki',
  'Suzuki',
  'Indian',
  'BMW',
  'Ducati',
  'Triumph',
  'KTM',
  'Zero',
  'Can-Am',
  'Aprilia',
  'Husqvarna',
  'Royal Enfield',
  'Moto Guzzi',
  'Vespa',
  'CF Moto',
];

const List<String> _oceaniaBrands = [
  'Honda',
  'Yamaha',
  'Kawasaki',
  'Suzuki',
  'KTM',
  'BMW',
  'Triumph',
  'Ducati',
  'Harley-Davidson',
  'Husqvarna',
  'Royal Enfield',
  'CF Moto',
  'Aprilia',
  'Indian',
  'Vespa',
];

const List<String> _latAmBrands = [
  'Honda',
  'Yamaha',
  'Bajaj',
  'Suzuki',
  'Kawasaki',
  'KTM',
  'BMW',
  'Harley-Davidson',
  'Royal Enfield',
  'Triumph',
  'Ducati',
  'TVS',
  'Hero',
  'CF Moto',
  'Vespa',
  'Benelli',
];

const List<String> _globalDefaultBrands = [
  'Honda',
  'Yamaha',
  'Kawasaki',
  'Suzuki',
  'BMW',
  'Ducati',
  'Triumph',
  'KTM',
  'Harley-Davidson',
  'Royal Enfield',
  'Bajaj',
  'TVS',
  'Hero',
  'Aprilia',
  'Husqvarna',
  'Indian',
  'Vespa',
  'Benelli',
  'CF Moto',
  'Moto Guzzi',
  'MV Agusta',
  'Piaggio',
  'SYM',
  'Kymco',
];

List<String> _priorityBrandsFor(String? countryCode) {
  final code = countryCode?.trim().toUpperCase();
  return switch (code) {
    'BD' => _bdBrands,
    'IN' => _inBrands,
    'NP' || 'LK' || 'BT' || 'MV' => _southAsiaBrands,
    'PK' => _pkBrands,
    'ID' ||
    'TH' ||
    'VN' ||
    'PH' ||
    'MY' ||
    'SG' ||
    'KH' ||
    'MM' ||
    'LA' =>
      _seaBrands,
    'TW' => _twBrands,
    'JP' => _jpBrands,
    'GB' || 'IE' => _gbBrands,
    'IT' || 'SM' || 'VA' => _itBrands,
    'DE' || 'AT' || 'CH' || 'LI' => _dachBrands,
    'SE' || 'NO' || 'DK' || 'FI' => _nordicBrands,
    'FR' ||
    'ES' ||
    'PT' ||
    'NL' ||
    'BE' ||
    'LU' ||
    'PL' ||
    'CZ' ||
    'GR' ||
    'RO' ||
    'HU' ||
    'HR' ||
    'SI' ||
    'SK' ||
    'BG' ||
    'LT' ||
    'LV' ||
    'EE' ||
    'MT' ||
    'CY' ||
    'AD' ||
    'MC' =>
      _euBrands,
    'US' || 'CA' => _naBrands,
    'AU' || 'NZ' => _oceaniaBrands,
    'BR' ||
    'MX' ||
    'AR' ||
    'CO' ||
    'CL' ||
    'PE' ||
    'EC' ||
    'UY' ||
    'PY' ||
    'BO' ||
    'CR' ||
    'PA' ||
    'DO' ||
    'GT' ||
    'SV' ||
    'HN' ||
    'NI' =>
      _latAmBrands,
    _ => _globalDefaultBrands,
  };
}

List<String> _prioritize(List<String> preferred, Iterable<String> all) {
  final allSet = all.toSet();
  final seen = <String>{};
  final result = <String>[];
  for (final item in preferred) {
    if (allSet.contains(item) && seen.add(item)) result.add(item);
  }
  for (final item in all) {
    if (seen.add(item)) result.add(item);
  }
  return List.unmodifiable(result);
}

List<String> get bikeCatalogBrands => bikeCatalog.keys.toList(growable: false);

/// All catalog brands ordered for [countryCode] (ISO 3166-1 alpha-2, e.g. from
/// `phoneCountryProvider`): local favourites first, then every remaining
/// global brand so any rider can always search or scroll to any make.
List<String> bikeCatalogBrandsForCountry(String? countryCode) =>
    _prioritize(_priorityBrandsFor(countryCode), bikeCatalog.keys);

const Set<String> _southAsiaCountries = {
  'BD',
  'IN',
  'NP',
  'LK',
  'BT',
  'MV',
  'PK'
};
const Set<String> _seaCountries = {
  'ID',
  'TH',
  'VN',
  'PH',
  'MY',
  'SG',
  'TW',
  'KH',
  'MM',
  'LA',
};

const Map<String, List<String>> _westernModelPriority = {
  'Yamaha': [
    'MT-07',
    'MT-09',
    'YZF-R7',
    'Tenere 700',
    'YZF-R1',
    'YZF-R3',
    'Tracer 9',
    'XSR700',
    'XSR900',
    'MT-03',
    'MT-10',
    'MT-125',
    'R125',
    'XMAX 300',
    'NMAX 155',
    'TMAX 560',
  ],
  'Honda': [
    'CB650R',
    'CBR650R',
    'CB500F',
    'NX500',
    'CBR500R',
    'Rebel 500',
    'Africa Twin',
    'Transalp 750',
    'NC750X',
    'CBR600RR',
    'CBR1000RR-R',
    'CB1000R',
    'Rebel 1100',
    'Grom',
    'CRF300L',
    'PCX 160',
    'Forza 350',
    'Gold Wing',
  ],
  'Suzuki': [
    'SV650',
    'V-Strom 650',
    'GSX-8S',
    'GSX-8R',
    'GSX-R600',
    'GSX-R750',
    'GSX-R1000',
    'Hayabusa',
    'V-Strom 800DE',
    'V-Strom 1050',
    'GSX-S750',
    'GSX-S1000',
    'Burgman 400',
    'DR-Z400S',
  ],
  'Kawasaki': [
    'Ninja 400',
    'Ninja 500',
    'Ninja 650',
    'Z650',
    'Z900',
    'Versys 650',
    'Ninja ZX-6R',
    'Ninja ZX-10R',
    'Vulcan S',
    'Eliminator 500',
    'KLR 650',
    'Z400',
    'Ninja 300',
    'Z900RS',
    'Ninja ZX-4RR',
    'Ninja H2',
  ],
  'KTM': [
    'Duke 390',
    '390 Adventure',
    '790 Duke',
    '890 Duke R',
    '890 Adventure',
    '1290 Super Adventure',
    '1390 Super Duke R',
    'RC 390',
    '300 EXC',
    'Duke 125',
  ],
  'Royal Enfield': [
    'Interceptor 650',
    'Continental GT 650',
    'Himalayan 450',
    'Classic 350',
    'Hunter 350',
    'Meteor 350',
    'Super Meteor 650',
    'Shotgun 650',
    'Guerrilla 450',
    'Bear 650',
  ],
};

const Map<String, List<String>> _seaModelPriority = {
  'Honda': [
    'PCX 160',
    'ADV 160',
    'Vario 160',
    'BeAT 110',
    'CB150R Streetfire',
    'CBR250RR',
    'Wave 110i',
    'Super Cub C125',
    'Forza 350',
    'CRF300L',
    'CB500X',
    'Africa Twin',
  ],
  'Yamaha': [
    'NMAX 155',
    'Aerox 155',
    'XMAX 300',
    'XSR 155',
    'R15',
    'MT-15',
    'YZF-R3',
    'MT-07',
    'MT-09',
    'Tenere 700',
  ],
  'Suzuki': [
    'GSX-R150',
    'Burgman Street',
    'Gixxer 250',
    'V-Strom 250 SX',
    'Hayabusa',
    'SV650',
  ],
  'Kawasaki': [
    'Ninja 250',
    'Ninja 400',
    'Z900',
    'Versys-X 300',
    'W175',
    'Ninja ZX-6R',
  ],
};

/// Models for [brand], case/whitespace-insensitive. Empty (not an error) for
/// a brand that isn't in the catalog — the model field still works, it just
/// has no suggestions to offer, exactly as if the rider typed a custom brand.
///
/// When [countryCode] is given and outside South Asia, multi-region brands put
/// models popular in that region first while keeping every catalog model
/// searchable below them.
List<String> modelsForBrand(String brand, {String? countryCode}) {
  final key = brand.trim().toLowerCase();
  for (final entry in bikeCatalog.entries) {
    if (entry.key.toLowerCase() == key) {
      final code = countryCode?.trim().toUpperCase();
      if (code == null || code.isEmpty || _southAsiaCountries.contains(code)) {
        return entry.value;
      }
      final preferred = _seaCountries.contains(code)
          ? _seaModelPriority[entry.key]
          : _westernModelPriority[entry.key];
      if (preferred == null) return entry.value;
      return _prioritize(preferred, entry.value);
    }
  }
  return const [];
}

/// A single representative brand hint for [countryCode] (for single-example
/// fields like Add/Edit Bike).
String brandExampleForCountry(String? countryCode) =>
    bikeCatalogBrandsForCountry(countryCode).first;

/// A single representative model hint for [countryCode].
String modelExampleForCountry(String? countryCode) {
  final brand = brandExampleForCountry(countryCode);
  final models = modelsForBrand(brand, countryCode: countryCode);
  if (brand == 'Yamaha' &&
      (countryCode == null ||
          _southAsiaCountries.contains(countryCode.trim().toUpperCase()))) {
    return 'MT-15';
  }
  return models.isNotEmpty ? models.first : 'MT-07';
}

/// Comma-separated brand hint for [countryCode] (e.g. onboarding first bike).
String brandExamplesHintForCountry(String? countryCode) {
  final code = countryCode?.trim().toUpperCase();
  if (code == 'BD') return 'Yamaha, Honda, Bajaj…';
  return '${bikeCatalogBrandsForCountry(code).take(3).join(', ')}…';
}

/// Comma-separated model hint for [countryCode].
String modelExamplesHintForCountry(String? countryCode) {
  final code = countryCode?.trim().toUpperCase();
  if (code == 'BD') return 'FZ-S, CB300R, Pulsar…';
  final topBrands = bikeCatalogBrandsForCountry(code).take(3);
  final models = <String>[
    for (final b in topBrands)
      if (modelsForBrand(b, countryCode: code).isNotEmpty)
        modelsForBrand(b, countryCode: code).first,
  ];
  return '${models.join(', ')}…';
}
