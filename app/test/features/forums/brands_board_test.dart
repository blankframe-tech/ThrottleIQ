import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/forums/domain/entities/forum_entity.dart';
import 'package:throttleiq/features/forums/domain/forum_directory.dart';

ForumEntity f(String id, ForumType type, String brand, int posts) =>
    ForumEntity(
      id: id,
      type: type,
      brand: brand,
      displayName: id,
      postCount: posts,
      createdAt: DateTime(2026),
    );

void main() {
  group('brandsBoardSourceIds', () {
    test(
      'brand and model forums of paddock brands with posts, busiest first',
      () {
        final ids = brandsBoardSourceIds([
          f('yamaha', ForumType.brand, 'Yamaha', 2),
          f('yamaha__mt_15', ForumType.bikeModel, 'yamaha', 9),
          f('honda__shine', ForumType.bikeModel, 'Honda', 5),
          f('empty', ForumType.bikeModel, 'Honda', 0),
          f('walton__x', ForumType.bikeModel, 'Walton', 50), // no paddock
          f(
            'c-yamaha-club',
            ForumType.custom,
            'Yamaha',
            40,
          ), // not a bike forum
          f('maintenance', ForumType.general, '', 30),
        ]);
        expect(ids, ['yamaha__mt_15', 'honda__shine', 'yamaha']);
      },
    );

    test('capped at max', () {
      final ids = brandsBoardSourceIds([
        for (var i = 0; i < 15; i++)
          f('ktm__$i', ForumType.bikeModel, 'KTM', i + 1),
      ], max: 4);
      expect(ids, ['ktm__14', 'ktm__13', 'ktm__12', 'ktm__11']);
    });

    test('includes global paddock brands with posts', () {
      final ids = brandsBoardSourceIds([
        f('ducati__panigale_v4', ForumType.bikeModel, 'Ducati', 8),
        f('triumph', ForumType.brand, 'Triumph', 5),
      ]);
      expect(ids, ['ducati__panigale_v4', 'triumph']);
    });

    test('no forums, no sources', () {
      expect(brandsBoardSourceIds(const []), isEmpty);
    });
  });

  group('brandPaddockFor', () {
    test('matches case- and space-insensitively', () {
      expect(brandPaddockFor(' royal enfield ')?.brand, 'Royal Enfield');
      expect(brandPaddockFor('KTM')?.accent, 0xFFFF6A00);
      expect(brandPaddockFor('ducati')?.slug, 'ducati');
      expect(brandPaddockFor('HARLEY-DAVIDSON')?.slug, 'harley_davidson');
      expect(brandPaddockFor('BMW')?.slug, 'bmw');
    });

    test('preserves original 9 brands slugs and accents', () {
      const expected = {
        'Yamaha': ('yamaha', 0xFF1F4FD8),
        'Honda': ('honda', 0xFFD62828),
        'Royal Enfield': ('royal_enfield', 0xFFB08D57),
        'KTM': ('ktm', 0xFFFF6A00),
        'Bajaj': ('bajaj', 0xFF1565C0),
        'TVS': ('tvs', 0xFF283593),
        'Suzuki': ('suzuki', 0xFF0050A0),
        'Kawasaki': ('kawasaki', 0xFF4CAF1A),
        'Hero': ('hero', 0xFFE53935),
      };
      for (final entry in expected.entries) {
        final paddock = brandPaddockFor(entry.key);
        expect(paddock, isNotNull, reason: entry.key);
        expect(paddock!.slug, entry.value.$1);
        expect(paddock.accent, entry.value.$2);
      }
    });

    test('unknown or empty brand has no paddock', () {
      expect(brandPaddockFor('Walton'), isNull);
      expect(brandPaddockFor(''), isNull);
    });
  });

  group('brandPaddocksForCountry', () {
    test('returns every paddock without duplicates for any country', () {
      for (final code in ['BD', 'GB', 'DE', 'US', 'IN', 'ID', null, 'ZZ']) {
        final list = brandPaddocksForCountry(code);
        expect(list.length, kBrandPaddocks.length, reason: 'country=$code');
        expect(list.map((p) => p.slug).toSet().length, kBrandPaddocks.length);
      }
    });

    test('orders regional brands ahead of distant ones', () {
      final gb = brandPaddocksForCountry('GB').map((p) => p.brand).toList();
      expect(gb.indexOf('Triumph'), lessThan(gb.indexOf('Bajaj')));

      final us = brandPaddocksForCountry('US').map((p) => p.brand).toList();
      expect(us.first, 'Harley-Davidson');
      expect(us.indexOf('Indian'), lessThan(us.indexOf('TVS')));

      final it = brandPaddocksForCountry('IT').map((p) => p.brand).toList();
      expect(it.first, 'Ducati');

      final bd = brandPaddocksForCountry('BD').map((p) => p.brand).toList();
      expect(bd.first, 'Yamaha');
    });
  });

  test('shown boards are a subset with unchanged identities', () {
    expect(
      kShownTopicBoards.toSet().difference(TopicBoard.values.toSet()),
      isEmpty,
    );
    expect(TopicBoard.wrenchBench.topic, 'Maintenance');
    expect(TopicBoard.oilReviews.topic, 'Engine Oil Review');
  });
}
