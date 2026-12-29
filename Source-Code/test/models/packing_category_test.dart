import 'package:flutter_test/flutter_test.dart';

import 'package:altitude_pack/data/default_packing_items.dart';
import 'package:altitude_pack/models/packing_category.dart';

void main() {
  test('exposes all reusable packing categories', () {
    expect(
      PackingCategory.values.map((category) => category.id),
      containsAll([
        'base_layers',
        'mid_layers',
        'outer_layers',
        'footwear',
        'accessories',
      ]),
    );
    expect(PackingCategory.footwear.label, 'Footwear');
  });

  test('assigns default packing items to their clothing categories', () {
    final categoriesByItem = {
      for (final item in defaultPackingItems) item.name: item.category,
    };

    expect(categoriesByItem['Waterproof shell'], PackingCategory.outerLayers);
    expect(
      categoriesByItem['Moisture-wicking base layer'],
      PackingCategory.baseLayers,
    );
    expect(categoriesByItem['Insulated jacket'], PackingCategory.midLayers);
    expect(categoriesByItem['Fleece mid-layer'], PackingCategory.midLayers);
    expect(
      categoriesByItem['Warm hat and gloves'],
      PackingCategory.accessories,
    );
    expect(categoriesByItem['Sun protection'], PackingCategory.accessories);
  });
}
