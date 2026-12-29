import 'package:material_ui/material_ui.dart';

import 'packing_category.dart';

class ClothingSuggestion {
  const ClothingSuggestion({
    required this.name,
    required this.description,
    required this.category,
    required this.icon,
  });

  final String name;
  final String description;
  final PackingCategory category;
  final IconData icon;
}
