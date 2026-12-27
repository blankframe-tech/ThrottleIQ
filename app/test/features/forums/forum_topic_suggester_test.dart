import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/forums/domain/entities/forum_post_entity.dart';
import 'package:throttleiq/features/forums/domain/forum_directory.dart';
import 'package:throttleiq/features/forums/domain/forum_topic_suggester.dart';

String brand(String name) => brandPaddockFor(name)!.slug;

void main() {
  group('suggestForumTopics', () {
    test('nothing to go on, nothing suggested', () {
      final s = suggestForumTopics('Morning ride to Sylhet');
      expect(s.topics, isEmpty);
      expect(s.postType, isNull);
    });

    test('a brand name, any case, suggests its paddock', () {
      expect(suggestForumTopics('my YAMAHA is great').topics, [
        brand('Yamaha'),
      ]);
      expect(suggestForumTopics('Royal Enfield ride').topics, [
        brand('Royal Enfield'),
      ]);
    });

    test('a catalogue model or family name suggests its brand', () {
      expect(suggestForumTopics('MT-15 chain').topics.first, brand('Yamaha'));
      expect(suggestForumTopics('pulsar 150 owners').topics, [brand('Bajaj')]);
      expect(suggestForumTopics('Gixxer SF top speed').topics, [
        brand('Suzuki'),
      ]);
    });

    test('Bangla brand spellings work', () {
      expect(suggestForumTopics('আমার হোন্ডা').topics, [brand('Honda')]);
    });

    test('problem words suggest Troubleshoot and the Wrench Bench', () {
      final s = suggestForumTopics("Bike won't start after rain");
      expect(s.postType, ForumPostType.troubleshoot);
      expect(s.topics, [TopicBoard.wrenchBench.slug]);
      expect(
        suggestForumTopics('ইঞ্জিনে সমস্যার কথা').postType,
        ForumPostType.troubleshoot,
      );
    });

    test('oil and mileage words pick their boards', () {
      expect(suggestForumTopics('Which engine oil?').topics, [
        TopicBoard.oilReviews.slug,
      ]);
      expect(suggestForumTopics('Getting 40 km/l').topics, [
        TopicBoard.mileageLab.slug,
      ]);
      expect(suggestForumTopics('মাইলেজ কত').topics, [
        TopicBoard.mileageLab.slug,
      ]);
    });

    test('English matches whole words only', () {
      expect(
        suggestForumTopics('toilet stop on the highway').topics,
        isNot(contains(TopicBoard.oilReviews.slug)),
      );
    });

    test('brand first, then boards, no repeats', () {
      final s = suggestForumTopics('Yamaha FZS oil leak issue, chain noise');
      expect(s.topics, [
        brand('Yamaha'),
        TopicBoard.wrenchBench.slug,
        TopicBoard.oilReviews.slug,
      ]);
    });

    test('guide and gear words suggest their post types', () {
      expect(
        suggestForumTopics('How to clean a carb').postType,
        ForumPostType.diyGuide,
      );
      expect(
        suggestForumTopics('New helmet review').postType,
        ForumPostType.gearReview,
      );
    });

    test('global brands and model families suggest their paddocks', () {
      expect(suggestForumTopics('Panigale V4 track prep').topics, [
        brand('Ducati'),
      ]);
      expect(suggestForumTopics('Street Triple 765 chain tension').topics, [
        brand('Triumph'),
        TopicBoard.wrenchBench.slug,
      ]);
      expect(suggestForumTopics('R1250GS engine oil change').topics, [
        brand('BMW'),
        TopicBoard.oilReviews.slug,
      ]);
      expect(suggestForumTopics('Harley Sportster exhaust').topics, [
        brand('Harley-Davidson'),
      ]);
      expect(suggestForumTopics('RSV4 coolant flush').topics, [
        brand('Aprilia'),
      ]);
      expect(suggestForumTopics('Svartpilen 401 service').topics, [
        brand('Husqvarna'),
        TopicBoard.wrenchBench.slug,
      ]);
      expect(suggestForumTopics('Indian Scout Bobber seat').topics, [
        brand('Indian'),
      ]);
      expect(suggestForumTopics('Guzzi V85 TT luggage').topics, [
        brand('Moto Guzzi'),
      ]);
      expect(suggestForumTopics('CFMOTO 450MT review').topics, [
        brand('CF Moto'),
      ]);
      expect(suggestForumTopics('TRK 502 windscreen').topics, [
        brand('Benelli'),
      ]);
      expect(suggestForumTopics('Vespa GTS 300 belt').topics, [
        brand('Vespa'),
      ]);
    });

    test('plain English words do not false-positive on global brands', () {
      expect(
        suggestForumTopics(
                'Saw a tiger near the reserve, my bike is a monster on hills')
            .topics,
        isEmpty,
      );
      expect(
        suggestForumTopics('Chief rider scouted the mountain road').topics,
        isEmpty,
      );
      expect(
        suggestForumTopics('Royal Enfield Classic 350').topics,
        [brand('Royal Enfield')],
      );
    });
  });
}
