import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/constants/bike_catalog.dart';

void main() {
  group('modelsForBrand', () {
    test('returns the catalog models for an exact brand match', () {
      expect(modelsForBrand('Yamaha'), contains('FZS'));
      expect(modelsForBrand('Ducati'), contains('Panigale V4'));
      expect(modelsForBrand('Triumph'), contains('Street Triple 765'));
      expect(modelsForBrand('BMW'), contains('R 1250 GS'));
      expect(modelsForBrand('Harley-Davidson'), contains('Sportster S'));
    });

    test('is case and whitespace insensitive', () {
      expect(modelsForBrand('  yamaha  '), modelsForBrand('Yamaha'));
      expect(modelsForBrand('YAMAHA'), modelsForBrand('Yamaha'));
      expect(modelsForBrand(' ducati '), modelsForBrand('Ducati'));
    });

    test('a brand not in the catalog returns no suggestions, not an error', () {
      expect(modelsForBrand('SomeCustomBrand'), isEmpty);
    });

    test('an empty brand returns no suggestions', () {
      expect(modelsForBrand(''), isEmpty);
    });

    test('prioritizes regional models while keeping all catalog models', () {
      final bdYamaha = modelsForBrand('Yamaha', countryCode: 'BD');
      final deYamaha = modelsForBrand('Yamaha', countryCode: 'DE');
      final idHonda = modelsForBrand('Honda', countryCode: 'ID');

      expect(bdYamaha.first, 'FZS');
      expect(deYamaha.first, 'MT-07');
      expect(deYamaha.toSet(), modelsForBrand('Yamaha').toSet());
      expect(deYamaha.length, modelsForBrand('Yamaha').length);

      expect(idHonda.first, 'PCX 160');
      expect(idHonda.toSet(), modelsForBrand('Honda').toSet());
    });
  });

  group('bikeCatalogBrands', () {
    test('lists every brand key in the catalog', () {
      expect(
        bikeCatalogBrands,
        containsAll([
          'Yamaha',
          'Honda',
          'Royal Enfield',
          'BMW',
          'Ducati',
          'Triumph',
          'Harley-Davidson',
          'Runner',
          'Walton',
        ]),
      );
      expect(bikeCatalogBrands.length, bikeCatalog.length);
    });
  });

  group('bikeCatalogBrandsForCountry', () {
    test('always returns every catalog brand with no duplicates', () {
      for (final code in [
        'BD',
        'GB',
        'DE',
        'IT',
        'US',
        'IN',
        'ID',
        'TH',
        'VN',
        'JP',
        'BR',
        'AU',
        'XX',
        '',
        null,
      ]) {
        final brands = bikeCatalogBrandsForCountry(code);
        expect(brands.length, bikeCatalog.length, reason: 'country=$code');
        expect(brands.toSet().length, bikeCatalog.length,
            reason: 'duplicates for country=$code');
        expect(brands, containsAll(bikeCatalogBrands), reason: 'country=$code');
      }
    });

    test('prioritizes local brands for each region', () {
      expect(bikeCatalogBrandsForCountry('BD').first, 'Yamaha');
      expect(bikeCatalogBrandsForCountry('BD').take(13),
          containsAll(['Runner', 'Walton']));
      expect(bikeCatalogBrandsForCountry('GB').first, 'Triumph');
      expect(bikeCatalogBrandsForCountry('DE').first, 'BMW');
      expect(bikeCatalogBrandsForCountry('IT').first, 'Ducati');
      expect(bikeCatalogBrandsForCountry('US').first, 'Harley-Davidson');
      expect(bikeCatalogBrandsForCountry('IN').first, 'Royal Enfield');
      expect(
        bikeCatalogBrandsForCountry('ID').take(5),
        containsAll(['Honda', 'Yamaha', 'Kawasaki', 'Suzuki', 'Vespa']),
      );
      expect(
        bikeCatalogBrandsForCountry('TH').take(5),
        containsAll(['Honda', 'Yamaha', 'Kawasaki', 'Suzuki', 'Vespa']),
      );
      expect(
        bikeCatalogBrandsForCountry('VN').take(5),
        containsAll(['Honda', 'Yamaha', 'Kawasaki', 'Suzuki', 'Vespa']),
      );
    });

    test('normalizes whitespace and casing on countryCode', () {
      expect(bikeCatalogBrandsForCountry(' gb '),
          bikeCatalogBrandsForCountry('GB'));
    });

    test('unknown or null country falls back to global order', () {
      expect(
          bikeCatalogBrandsForCountry(null), bikeCatalogBrandsForCountry('ZZ'));
      expect(bikeCatalogBrandsForCountry(null).first, 'Honda');
    });
  });

  group('country hint helpers', () {
    test('return localized regional examples and handle null', () {
      expect(brandExampleForCountry('BD'), 'Yamaha');
      expect(brandExampleForCountry('US'), 'Harley-Davidson');
      expect(brandExampleForCountry(null), 'Honda');

      expect(modelExampleForCountry('BD'), 'MT-15');
      expect(modelExampleForCountry('GB'), 'Speed 400');

      expect(brandExamplesHintForCountry('BD'), 'Yamaha, Honda, Bajaj…');
      expect(modelExamplesHintForCountry('BD'), 'FZ-S, CB300R, Pulsar…');
      expect(brandExamplesHintForCountry('US'), startsWith('Harley-Davidson'));
      expect(brandExamplesHintForCountry(null), startsWith('Honda, Yamaha'));
      expect(modelExamplesHintForCountry(null), isNotEmpty);
    });
  });
}
