import 'package:flutter_test/flutter_test.dart';

import 'package:altitude_pack/services/packing_recommendation_service.dart';

void main() {
  const service = PackingRecommendationService();

  test('cold temperatures include insulating layers', () {
    final names = service.recommendationsFor(0).map((item) => item.name);

    expect(names, contains('Insulated jacket'));
    expect(names, contains('Warm hat and gloves'));
    expect(names, isNot(contains('Sun protection')));
  });

  test('warm temperatures include breathable clothing and sun protection', () {
    final names = service.recommendationsFor(20).map((item) => item.name);

    expect(names, contains('Breathable clothing'));
    expect(names, contains('Sun protection'));
    expect(names, isNot(contains('Insulated jacket')));
  });
}
