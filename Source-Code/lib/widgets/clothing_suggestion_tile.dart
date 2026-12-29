import 'package:material_ui/material_ui.dart';

import '../models/clothing_suggestion.dart';

class ClothingSuggestionTile extends StatelessWidget {
  const ClothingSuggestionTile({required this.suggestion, super.key});

  final ClothingSuggestion suggestion;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ExpansionTile(
        leading: CircleAvatar(child: Icon(suggestion.icon)),
        title: Text(suggestion.name),
        subtitle: Text(suggestion.description),
        childrenPadding: const EdgeInsets.fromLTRB(72, 0, 16, 16),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Why this layer?',
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ),
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(suggestion.category.purpose),
          ),
        ],
      ),
    );
  }
}
