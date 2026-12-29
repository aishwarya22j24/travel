import 'package:material_ui/material_ui.dart';

class PackingItem {
  const PackingItem({
    required this.name,
    required this.description,
    required this.icon,
    required this.minimumTemperatureCelsius,
    required this.maximumTemperatureCelsius,
  });

  final String name;
  final String description;
  final IconData icon;
  final double minimumTemperatureCelsius;
  final double maximumTemperatureCelsius;

  bool isRecommendedAt(double temperatureCelsius) {
    return temperatureCelsius >= minimumTemperatureCelsius &&
        temperatureCelsius <= maximumTemperatureCelsius;
  }
}
