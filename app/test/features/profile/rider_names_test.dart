import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/profile/domain/rider_names.dart';

void main() {
  group('starting handle', () {
    final valid = matches(RegExp(r'^[a-z0-9_]{3,20}$'));

    test('comes from the name', () {
      expect(defaultUsername('Abrar Shifa'), 'abrar_shifa');
      expect(defaultUsername("  José  O'Díaz "), 'jose_o_diaz');
      expect(defaultUsername('Mohammad Asaduzzaman Khan'), 'mohammad_asaduzz');
    });

    test('is words when the name is missing, too short or not Latin', () {
      for (final name in [null, '', 'Al', 'আবরার শিফা', '山田太郎', 'Nguyễn']) {
        for (var i = 0; i < 50; i++) {
          final handle = defaultUsername(name);
          expect(handle, matches(RegExp(r'^[a-z]+_(rider|biker)_\d{3}$')));
          expect(handle, valid);
        }
      }
    });

    test('never shows an email sent as the name', () {
      expect(defaultUsername('rahim.uddin@example.com', Random(1)),
          isNot(contains('rahim')));
    });
  });

  group('name search', () {
    bool found(String query, String name, [String? nickname]) {
      final term = nameSearchTerm(query);
      return term != null &&
          nameSearchKeys(name, nickname).contains(term) &&
          nameMatches(query, name, nickname);
    }

    test('finds the start of any word, in any case, with or without accents',
        () {
      for (final q in ['a', 'ABR', 'abrar sh', 'shifa', ' Abrar  Shifa ']) {
        expect(found(q, 'Abrar Shifa'), isTrue, reason: q);
      }
      expect(found('jose', 'José Díaz'), isTrue);
      expect(found('José', 'Jose Diaz'), isTrue);
      expect(found('শিফা', 'আবরার শিফা'), isTrue);
      expect(found('turbo', 'Abrar Shifa', 'Turbo Bhai'), isTrue);
      expect(found('Mohammad Asaduzzaman Kh', 'Mohammad Asaduzzaman Khan'),
          isTrue);
    });

    test('does not find the middle of a word, or nothing at all', () {
      expect(found('hifa', 'Abrar Shifa'), isFalse);
      expect(found('  ', 'Abrar Shifa'), isFalse);
      expect(found('Mohammad Asaduzzaman Kx', 'Mohammad Asaduzzaman Khan'),
          isFalse);
    });

    test('stays within the 150 firestore.rules allows', () {
      final long = List.filled(8, 'abcdefghijklmnopqrst').join(' ');
      expect(nameSearchKeys(long, long.toUpperCase()).length,
          lessThanOrEqualTo(150));
      String words(String mark) =>
          List.generate(8, (i) => '$mark${i}cdefghijklmnopqrst').join(' ');
      expect(nameSearchKeys(words('a'), words('b')).length, lessThan(151));
    });

    // The backfill script writes the same keys; its test reads this file too.
    test('keys match the shared fixture', () {
      final cases = jsonDecode(
          File('../scripts/test/fixtures/name_search.json').readAsStringSync());
      for (final c in cases as List) {
        expect(nameSearchKeys(c['displayName'] as String, c['nickname']),
            c['keys']);
      }
    });
  });
}
