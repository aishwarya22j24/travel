import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:altitude_pack/models/clothing_suggestion.dart';
import 'package:altitude_pack/models/packing_category.dart';
import 'package:altitude_pack/widgets/clothing_suggestion_tile.dart';

void main() {
  testWidgets('shows item summary and expands to explain its layer purpose', (
    tester,
  ) async {
    const suggestion = ClothingSuggestion(
      name: 'Fleece mid-layer',
      description: 'A warm layer for cool stops.',
      category: PackingCategory.midLayers,
      icon: Icons.layers_outlined,
    );

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: ClothingSuggestionTile(suggestion: suggestion)),
      ),
    );

    expect(find.text(suggestion.name), findsOneWidget);
    expect(find.text(suggestion.description), findsOneWidget);
    expect(find.text(suggestion.category.purpose), findsNothing);

    await tester.tap(find.byType(ExpansionTile));
    await tester.pumpAndSettle();

    expect(find.text('Why this layer?'), findsOneWidget);
    expect(find.text(suggestion.category.purpose), findsOneWidget);
  });
}
