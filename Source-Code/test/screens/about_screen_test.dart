import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:altitude_pack/models/clothing_suggestion.dart';
import 'package:altitude_pack/screens/about_screen.dart';
import 'package:altitude_pack/screens/recommendations_screen.dart';

void main() {
  testWidgets('about explains clothing layers and weather variability', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: AboutScreen()));
    expect(find.text('Altitude Pack'), findsOneWidget);
    expect(find.bySemanticsLabel('Mountain'), findsOneWidget);
    final aboutScroll = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Base layer'),
      200,
      scrollable: aboutScroll,
    );
    await tester.pumpAndSettle();
    expect(find.text('Base layer'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Footwear and accessories'),
      200,
      scrollable: aboutScroll,
    );
    await tester.pumpAndSettle();
    expect(find.text('Footwear and accessories'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.scrollUntilVisible(
      find.text('Use this as a general reference'),
      200,
      scrollable: aboutScroll,
    );
    await tester.pumpAndSettle();
    expect(
      find.textContaining(
        'Actual temperature, wind, precipitation, and activity can change',
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
    semantics.dispose();
  });

  testWidgets('recommendations empty state stays readable on a small screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: RecommendationsScreen(
          temperatureBand: null,
          onGenerateChecklist: _ignoreSuggestions,
        ),
      ),
    );

    expect(find.text('Choose a temperature range'), findsOneWidget);
    expect(
      find.text('Choose a temperature range before continuing.'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}

void _ignoreSuggestions(List<ClothingSuggestion> suggestions) {}
