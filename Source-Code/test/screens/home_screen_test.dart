import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:altitude_pack/screens/about_screen.dart';
import 'package:altitude_pack/screens/main_navigation_screen.dart';
import 'package:altitude_pack/screens/my_packing_list_screen.dart';
import 'package:altitude_pack/screens/recommendations_screen.dart';
import 'package:altitude_pack/screens/temperature_selection_screen.dart';

void main() {
  testWidgets('home actions and navigation bar reach every screen', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: MainNavigationScreen()));

    expect(find.text('Altitude Pack'), findsOneWidget);
    await tester.tap(find.text('Start Packing'));
    await tester.pumpAndSettle();
    expect(find.byType(TemperatureSelectionScreen), findsOneWidget);
    expect(find.text('4°C'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('navigation-recommendations')));
    await tester.pumpAndSettle();
    expect(find.byType(RecommendationsScreen), findsOneWidget);
    expect(find.textContaining('4°C'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('navigation-my-list')));
    await tester.pumpAndSettle();
    expect(find.byType(MyPackingListScreen), findsOneWidget);
    expect(find.text('Your list is ready to start'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('navigation-about')));
    await tester.pumpAndSettle();
    expect(find.byType(AboutScreen), findsOneWidget);
    expect(find.textContaining('mountain packing reference'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('navigation-home')));
    await tester.pumpAndSettle();
    expect(find.text('Start Packing'), findsOneWidget);
  });
}
