import 'package:material_ui/material_ui.dart';

import 'packing_category.dart';

class PackingItem {
  const PackingItem({
    required this.name,
    required this.description,
    required this.category,
    required this.icon,
    required this.minimumTemperatureCelsius,
    required this.maximumTemperatureCelsius,
  });

  final String name;
  final String description;
  final PackingCategory category;
  final IconData icon;
  final double minimumTemperatureCelsius;
  final double maximumTemperatureCelsius;

  bool isRecommendedAt(double temperatureCelsius) {
    return temperatureCelsius >= minimumTemperatureCelsius &&
        temperatureCelsius <= maximumTemperatureCelsius;
  }
}
