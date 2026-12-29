import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:altitude_pack/screens/home_screen.dart';
import 'package:altitude_pack/screens/my_packing_list_screen.dart';
import 'package:altitude_pack/screens/packing_screen.dart';

void main() {
  testWidgets('home actions open the packing and personal list screens', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    expect(find.text('Altitude Pack'), findsOneWidget);
    expect(find.textContaining('mountain trip'), findsOneWidget);

    await tester.tap(find.text('Start Packing'));
    await tester.pumpAndSettle();
    expect(find.byType(PackingScreen), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('My Packing List'));
    await tester.pumpAndSettle();
    expect(find.byType(MyPackingListScreen), findsOneWidget);
  });

  testWidgets('empty packing list can start a packing session', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: MyPackingListScreen()));

    expect(find.text('Your list is ready to start'), findsOneWidget);
    await tester.tap(find.text('Start Packing'));
    await tester.pumpAndSettle();

    expect(find.byType(PackingScreen), findsOneWidget);
  });
}
