import 'packing_category.dart';

class PackingChecklistItem {
  const PackingChecklistItem({
    required this.name,
    required this.description,
    required this.category,
    required this.isCustom,
    this.isChecked = false,
  });

  final String name;
  final String description;
  final PackingCategory category;
  final bool isCustom;
  final bool isChecked;

  PackingChecklistItem copyWith({
    String? name,
    PackingCategory? category,
    bool? isCustom,
    bool? isChecked,
  }) {
    return PackingChecklistItem(
      name: name ?? this.name,
      description: description,
      category: category ?? this.category,
      isCustom: isCustom ?? this.isCustom,
      isChecked: isChecked ?? this.isChecked,
    );
  }
}
