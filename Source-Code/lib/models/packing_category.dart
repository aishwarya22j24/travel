enum PackingCategory {
  baseLayers(
    'base_layers',
    'Base Layers',
    'Worn next to your skin, they move sweat away and help keep you comfortable.',
  ),
  midLayers(
    'mid_layers',
    'Mid Layers',
    'Trap warm air; add or remove them as your effort or the weather changes.',
  ),
  outerLayers(
    'outer_layers',
    'Outer Layers',
    'Help block wind and rain, keeping your inner layers drier.',
  ),
  footwear(
    'footwear',
    'Footwear',
    'Protects your feet and provides grip and support on uneven trails.',
  ),
  accessories(
    'accessories',
    'Accessories',
    'Protect small areas like your head, hands, and neck from sun or cold.',
  );

  const PackingCategory(this.id, this.label, this.purpose);

  final String id;
  final String label;
  final String purpose;
}
