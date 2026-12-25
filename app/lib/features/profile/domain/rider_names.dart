/// Finding a rider by name, and a readable starting @handle from it.
library;

import 'dart:math';

const _accents = {
  'àáâãäåā': 'a',
  'çćč': 'c',
  'èéêëēę': 'e',
  'ìíîïī': 'i',
  'ñń': 'n',
  'òóôõöøō': 'o',
  'ùúûüū': 'u',
  'ýÿ': 'y',
  'šś': 's',
  'žźż': 'z',
};
final _plainLetter = {
  for (final MapEntry(:key, :value) in _accents.entries)
    for (final c in key.split('')) c: value,
};

/// Lowercase, common accents dropped, single spaces: "José  Díaz" and
/// "jose diaz" are the same name to a search.
/// Keep in step with `normalise` in scripts/oneoff/backfill_name_search.js.
String normaliseName(String s) => s
    .toLowerCase()
    .split('')
    .map((c) => _plainLetter[c] ?? c)
    .join()
    .trim()
    .replaceAll(RegExp(r'\s+'), ' ');

/// Longest prefix stored in `nameSearch`.
const _maxKey = 15;

String _cut(String s) => String.fromCharCodes(s.runes.take(_maxKey));

/// [normalised] from the start of each of its first five words.
List<String> _tails(String normalised) {
  final words = normalised.split(' ');
  return [
    for (var i = 0; i < min(words.length, 5); i++) words.sublist(i).join(' '),
  ];
}

/// `users/{uid}.nameSearch`: every prefix a search can match, because
/// Firestore only matches whole values. "Abrar Shifa" is found by "abr",
/// "shi" and "abrar sh". firestore.rules caps the list at 150.
List<String> nameSearchKeys(String displayName, String? nickname) => {
      for (final name in [displayName, nickname ?? ''])
        for (final tail in _tails(normaliseName(name)))
          for (var n = 1; n <= min(tail.runes.length, _maxKey); n++)
            String.fromCharCodes(tail.runes.take(n)),
    }.toList();

/// The `nameSearch` value to look up for a typed [query]; null for none.
String? nameSearchTerm(String query) {
  final q = _cut(normaliseName(query));
  return q.isEmpty ? null : q;
}

/// Whether [query] starts any word of the rider's shown names. The stored keys
/// are written by each rider's own phone, so results are checked against the
/// names people will see.
bool nameMatches(String query, String displayName, String? nickname) {
  final q = normaliseName(query);
  return q.isNotEmpty &&
      [displayName, nickname ?? '']
          .any((n) => _tails(normaliseName(n)).any((t) => t.startsWith(q)));
}

/// A new rider's starting @handle: their name ("Abrar Shifa" →
/// `abrar_shifa`), or words like `night_rider_482` when there is no name or it
/// isn't in Latin letters. Never from the email: a public handle must not
/// reveal it.
String defaultUsername([String? name, Random? random]) {
  final fromName = _handleFrom(name ?? '');
  if (fromName != null) return fromName;
  final rnd = random ?? Random.secure();
  const first = [
    'night', 'swift', 'steady', 'sunny', 'coastal', //
    'misty', 'monsoon', 'highway', 'happy', 'early',
  ];
  const second = ['rider', 'biker'];
  return '${first[rnd.nextInt(first.length)]}_'
      '${second[rnd.nextInt(second.length)]}_${100 + rnd.nextInt(900)}';
}

String? _handleFrom(String name) {
  final n = normaliseName(name);
  // Some sign-in providers send the email as the name. A name with letters
  // that have no plain form would come out with holes in it.
  if (n.contains('@') || n.runes.any((c) => c > 127)) return null;
  var handle = n.replaceAll(RegExp(r'[^a-z0-9]+'), '_');
  // 16 leaves room for the number added when a handle is taken.
  if (handle.length > 16) handle = handle.substring(0, 16);
  handle = handle.replaceAll(RegExp(r'^_+|_+$'), '');
  return handle.length < 3 ? null : handle;
}
