enum PackingCategory {
  baseLayers('base_layers', 'Base Layers'),
  midLayers('mid_layers', 'Mid Layers'),
  outerLayers('outer_layers', 'Outer Layers'),
  footwear('footwear', 'Footwear'),
  accessories('accessories', 'Accessories');

  const PackingCategory(this.id, this.label);

  final String id;
  final String label;
}
