import 'packing_category.dart';

class PackingChecklistItem {
  const PackingChecklistItem({
    required this.name,
    required this.description,
    required this.isCustom,
    this.category,
    this.isChecked = false,
  });

  final String name;
  final String description;
  final PackingCategory? category;
  final bool isCustom;
  final bool isChecked;

  PackingChecklistItem copyWith({bool? isCustom, bool? isChecked}) {
    return PackingChecklistItem(
      name: name,
      description: description,
      category: category,
      isCustom: isCustom ?? this.isCustom,
      isChecked: isChecked ?? this.isChecked,
    );
  }
}
