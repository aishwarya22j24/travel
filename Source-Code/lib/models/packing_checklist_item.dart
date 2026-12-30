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

  Map<String, Object> toJson() => {
    'name': name,
    'description': description,
    'category': category.id,
    'isCustom': isCustom,
    'isChecked': isChecked,
  };

  factory PackingChecklistItem.fromJson(Map<String, dynamic> json) {
    final name = json['name'];
    final description = json['description'];
    final categoryId = json['category'];
    final isCustom = json['isCustom'];
    final isChecked = json['isChecked'] ?? false;

    if (name is! String ||
        description is! String ||
        categoryId is! String ||
        isCustom is! bool ||
        isChecked is! bool) {
      throw const FormatException('Invalid packing checklist item data.');
    }

    final category = PackingCategory.values.firstWhere(
      (candidate) => candidate.id == categoryId,
      orElse: () =>
          throw FormatException('Unknown packing category: $categoryId'),
    );

    return PackingChecklistItem(
      name: name,
      description: description,
      category: category,
      isCustom: isCustom,
      isChecked: isChecked,
    );
  }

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
