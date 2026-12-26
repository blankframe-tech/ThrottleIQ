import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/poi_directory/data/services/overpass_service.dart';
import 'package:throttleiq/features/poi_directory/domain/entities/place_entity.dart';

void main() {
  final service = OverpassService();

  group('OverpassService.parseElement', () {
    test('maps amenity=fuel to PlaceCategory.fuel', () {
      final candidate = service.parseElement({
        'id': 123,
        'lat': 23.81,
        'lon': 90.41,
        'tags': {'amenity': 'fuel', 'name': 'Petro Bangla'},
      });

      expect(candidate, isNotNull);
      expect(candidate!.osmId, 'node/123');
      expect(candidate.category, PlaceCategory.fuel);
      expect(candidate.name, 'Petro Bangla');
    });

    test('maps craft=motorcycle_repair to PlaceCategory.garage', () {
      final candidate = service.parseElement({
        'id': 456,
        'lat': 23.81,
        'lon': 90.41,
        'tags': {'craft': 'motorcycle_repair'},
      });

      expect(candidate!.category, PlaceCategory.garage);
    });

    test('maps shop=motorcycle_repair to PlaceCategory.garage', () {
      final candidate = service.parseElement({
        'id': 457,
        'lat': 14.6,
        'lon': 121.0,
        'tags': {'shop': 'motorcycle_repair', 'name': 'Mang Jun Motor'},
      });

      expect(candidate!.category, PlaceCategory.garage);
    });

    test('maps shop=motorcycle to PlaceCategory.parts', () {
      final candidate = service.parseElement({
        'id': 789,
        'lat': 23.81,
        'lon': 90.41,
        'tags': {'shop': 'motorcycle'},
      });

      expect(candidate!.category, PlaceCategory.parts);
    });

    test('falls back to a category label when the node has no name', () {
      final candidate = service.parseElement({
        'id': 1,
        'lat': 23.81,
        'lon': 90.41,
        'tags': {'amenity': 'fuel'},
      });

      expect(candidate!.name, PlaceCategory.fuel.displayName);
    });

    test('builds an address from addr:* tags, skipping missing ones', () {
      final candidate = service.parseElement({
        'id': 2,
        'lat': 23.81,
        'lon': 90.41,
        'tags': {
          'amenity': 'fuel',
          'addr:street': 'Mirpur Road',
          'addr:city': 'Dhaka',
        },
      });

      expect(candidate!.address, 'Mirpur Road, Dhaka');
    });

    // A restaurant used to be "unrelated". It isn't any more: the recreation
    // category exists precisely to cover the biker-cafe / ride-out stop-off
    // kind of place, so food amenities now classify rather than being dropped.
    test('classifies a restaurant as recreation', () {
      final candidate = service.parseElement({
        'id': 3,
        'lat': 23.81,
        'lon': 90.41,
        'tags': {'amenity': 'restaurant'},
      });

      expect(candidate, isNotNull);
      expect(candidate!.category, PlaceCategory.recreation);
    });

    test('classifies a cafe as recreation', () {
      final candidate = service.parseElement({
        'id': 5,
        'lat': 23.81,
        'lon': 90.41,
        'tags': {'amenity': 'cafe', 'name': 'Highway Riders Cafe'},
      });

      expect(candidate, isNotNull);
      expect(candidate!.category, PlaceCategory.recreation);
      expect(candidate.name, 'Highway Riders Cafe');
    });

    test('classifies a viewpoint as recreation', () {
      final candidate = service.parseElement({
        'id': 6,
        'lat': 23.81,
        'lon': 90.41,
        'tags': {'tourism': 'viewpoint'},
      });

      expect(candidate, isNotNull);
      expect(candidate!.category, PlaceCategory.recreation);
    });

    test('still returns null for a genuinely unrelated tag', () {
      final candidate = service.parseElement({
        'id': 7,
        'lat': 23.81,
        'lon': 90.41,
        'tags': {'amenity': 'pharmacy'},
      });

      expect(candidate, isNull);
    });

    test('returns null when coordinates are missing', () {
      final candidate = service.parseElement({
        'id': 4,
        'tags': {'amenity': 'fuel'},
      });

      expect(candidate, isNull);
    });
  });

  group('OverpassService.parseElement ways (issues §101.P5)', () {
    test('reads coords from center for a way and keeps its type in osmId', () {
      final candidate = service.parseElement({
        'type': 'way',
        'id': 1,
        'center': {'lat': 23.7, 'lon': 90.4},
        'tags': {'amenity': 'fuel'},
      });

      expect(candidate, isNotNull);
      expect(candidate!.osmId, 'way/1');
      expect(candidate.latitude, 23.7);
      expect(candidate.longitude, 90.4);
    });

    test('a typed node keeps the node/<id> osmId', () {
      final candidate = service.parseElement({
        'type': 'node',
        'id': 9,
        'lat': 23.81,
        'lon': 90.41,
        'tags': {'amenity': 'fuel'},
      });

      expect(candidate!.osmId, 'node/9');
    });
  });

  group('OverpassService.fetchNearby request (issues §101.P5)', () {
    test('sends a User-Agent and client timeouts; a failure throws', () async {
      RequestOptions? captured;
      final dio = Dio()
        ..interceptors.add(InterceptorsWrapper(
          onRequest: (options, handler) {
            captured = options;
            handler.reject(DioException.connectionTimeout(
              timeout: const Duration(seconds: 10),
              requestOptions: options,
            ));
          },
        ));

      await expectLater(
        OverpassService(dio: dio).fetchNearby(
          latitude: 23.81,
          longitude: 90.41,
          radiusMeters: 5000,
        ),
        throwsA(isA<DioException>()),
      );
      expect(captured, isNotNull);
      expect(captured!.headers['User-Agent'], OverpassService.userAgent);
      expect(captured!.receiveTimeout, isNotNull);
      expect(captured!.receiveTimeout, greaterThan(Duration.zero));
      expect(captured!.sendTimeout, isNotNull);
      final query = (captured!.data as Map)['data'] as String;
      expect(query, contains('nwr["amenity"="fuel"]'));
      expect(query, contains('out center;'));
    });
  });

  test('an import is capped: motorcycle places first, then the nearest', () {
    OverpassCandidate c(String id, PlaceCategory category, double lat) =>
        OverpassCandidate(
            osmId: id,
            name: id,
            category: category,
            latitude: lat,
            longitude: 90.41,
            address: '');

    final picked = nearestImportCandidates([
      for (var i = 0; i < 200; i++)
        c('cafe$i', PlaceCategory.recreation, 23.81 + i * 0.0001),
      c('farPump', PlaceCategory.fuel, 23.99),
      c('nearPump', PlaceCategory.fuel, 23.82),
    ], 23.81, 90.41);

    expect(picked, hasLength(osmImportMaxPlaces));
    expect([picked[0].osmId, picked[1].osmId], ['nearPump', 'farPump']);
    expect(picked[2].osmId, 'cafe0');
    expect(picked.map((p) => p.osmId), isNot(contains('cafe199')));
  });

  test('an import keeps the nearest places, motorcycle ones before cafes', () {
    OverpassCandidate at(String id, PlaceCategory category, double lat) =>
        OverpassCandidate(
          osmId: id,
          name: id,
          category: category,
          latitude: lat,
          longitude: 90.4,
          address: '',
        );
    final kept = nearestImportCandidates([
      at('cafe', PlaceCategory.recreation, 23.8),
      for (var i = osmImportMaxPlaces; i > 0; i--)
        at('pump$i', PlaceCategory.fuel, 23.8 + i * 0.001),
    ], 23.8, 90.4);

    expect(kept, hasLength(osmImportMaxPlaces));
    expect(kept.first.osmId, 'pump1');
    expect(kept.map((c) => c.osmId), isNot(contains('cafe')));
  });
}
