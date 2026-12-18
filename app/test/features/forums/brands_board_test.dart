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

    test('no forums, no sources', () {
      expect(brandsBoardSourceIds(const []), isEmpty);
    });
  });

  group('brandPaddockFor', () {
    test('matches case- and space-insensitively', () {
      expect(brandPaddockFor(' royal enfield ')?.brand, 'Royal Enfield');
      expect(brandPaddockFor('KTM')?.accent, 0xFFFF6A00);
    });

    test('unknown or empty brand has no paddock', () {
      expect(brandPaddockFor('Walton'), isNull);
      expect(brandPaddockFor(''), isNull);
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
