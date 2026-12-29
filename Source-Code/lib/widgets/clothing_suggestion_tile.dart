import 'package:material_ui/material_ui.dart';

import '../models/clothing_suggestion.dart';

class ClothingSuggestionTile extends StatelessWidget {
  const ClothingSuggestionTile({required this.suggestion, super.key});

  final ClothingSuggestion suggestion;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(child: Icon(suggestion.icon)),
        title: Text(suggestion.name),
        subtitle: Text(suggestion.description),
      ),
    );
  }
}
