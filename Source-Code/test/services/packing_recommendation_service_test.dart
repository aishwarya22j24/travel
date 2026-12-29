import 'package:flutter_test/flutter_test.dart';

import 'package:altitude_pack/data/temperature_bands.dart';
import 'package:altitude_pack/models/packing_category.dart';
import 'package:altitude_pack/models/temperature_band.dart';
import 'package:altitude_pack/services/packing_recommendation_service.dart';

void main() {
  const service = PackingRecommendationService();

  test('each band has core categories and cold-weather insulation', () {
    for (final band in defaultTemperatureBands) {
      final suggestions = service.recommendationsFor(band);
      final categories = suggestions
          .map((suggestion) => suggestion.category)
          .toSet();

      expect(suggestions, isNotEmpty, reason: band.label);
      expect(
        categories,
        containsAll([
          PackingCategory.baseLayers,
          PackingCategory.outerLayers,
          PackingCategory.footwear,
          PackingCategory.accessories,
        ]),
        reason: band.label,
      );
      if (band.id != 'above_15_c') {
        expect(categories, contains(PackingCategory.midLayers));
      }
    }
  });

  test('warm and sub-zero bands return practical distinct clothing', () {
    final warmNames = service
        .recommendationsFor(defaultTemperatureBands.first)
        .map((suggestion) => suggestion.name);
    final coldNames = service
        .recommendationsFor(defaultTemperatureBands.last)
        .map((suggestion) => suggestion.name);

    expect(warmNames, contains('Light moisture-wicking shirt'));
    expect(warmNames, contains('Breathable trail shoes'));
    expect(coldNames, contains('Heavyweight thermal base layers'));
    expect(coldNames, contains('Insulated winter boots'));
    expect(coldNames, isNot(contains('Light hiking trousers or shorts')));
  });

  test('rejects bands without locally defined recommendations', () {
    const unknownBand = TemperatureBand(
      id: 'unknown',
      label: 'Unknown',
      description: 'No local recommendations.',
      representativeTemperatureCelsius: 0,
    );

    expect(() => service.recommendationsFor(unknownBand), throwsArgumentError);
  });
}
