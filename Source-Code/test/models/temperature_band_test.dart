import 'package:flutter_test/flutter_test.dart';

import 'package:altitude_pack/models/temperature_band.dart';

void main() {
  const band = TemperatureBand(
    id: 'cool',
    label: 'Cool',
    description: 'Bring insulating layers.',
    representativeTemperatureCelsius: 5,
    minimumTemperatureCelsius: 0,
    maximumTemperatureCelsius: 10,
  );

  test('stores band metadata and includes both boundaries', () {
    expect(band.id, 'cool');
    expect(band.label, 'Cool');
    expect(band.description, 'Bring insulating layers.');
    expect(band.contains(0), isTrue);
    expect(band.contains(10), isTrue);
  });

  test('supports a band with one unbounded edge', () {
    const coldBand = TemperatureBand(
      id: 'cold',
      label: 'Cold',
      description: 'Pack warm layers.',
      representativeTemperatureCelsius: -5,
      maximumTemperatureCelsius: 0,
    );

    expect(coldBand.contains(-20), isTrue);
    expect(coldBand.contains(1), isFalse);
  });
}
