import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:altitude_pack/screens/main_navigation_screen.dart';
import 'package:altitude_pack/screens/splash_screen.dart';

void main() {
  testWidgets('shows the brand before navigating to the home screen', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MaterialApp(home: SplashScreen()));

    expect(find.text('Altitude Pack'), findsOneWidget);
    expect(find.text('Pack light. Go higher.'), findsOneWidget);
    expect(find.byType(MainNavigationScreen), findsNothing);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.byType(MainNavigationScreen), findsOneWidget);
  });
}
