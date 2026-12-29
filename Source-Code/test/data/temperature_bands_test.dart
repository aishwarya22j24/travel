import 'package:flutter_test/flutter_test.dart';

import 'package:altitude_pack/data/temperature_bands.dart';

void main() {
  test('defines five bands with non-overlapping endpoint ownership', () {
    expect(defaultTemperatureBands, hasLength(5));

    const expectedBandIds = <(double, String)>[
      (15.1, 'above_15_c'),
      (15, '5_to_15_c'),
      (5, '5_to_15_c'),
      (4.9, '0_to_5_c'),
      (0, '0_to_5_c'),
      (-0.1, 'minus_10_to_0_c'),
      (-10, 'minus_10_to_0_c'),
      (-10.1, 'below_minus_10_c'),
    ];

    for (final (temperature, expectedBandId) in expectedBandIds) {
      final matches = defaultTemperatureBands
          .where((band) => band.contains(temperature))
          .toList();

      expect(
        matches,
        hasLength(1),
        reason: '$temperature°C must belong to exactly one band.',
      );
      expect(matches.single.id, expectedBandId);
      expect(
        matches.single.contains(
          matches.single.representativeTemperatureCelsius,
        ),
        isTrue,
      );
    }
  });
}
