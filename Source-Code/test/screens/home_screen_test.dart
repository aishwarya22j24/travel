import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:altitude_pack/models/packing_category.dart';
import 'package:altitude_pack/models/packing_checklist_item.dart';
import 'package:altitude_pack/screens/about_screen.dart';
import 'package:altitude_pack/screens/main_navigation_screen.dart';
import 'package:altitude_pack/screens/my_packing_list_screen.dart';
import 'package:altitude_pack/screens/recommendations_screen.dart';
import 'package:altitude_pack/screens/temperature_selection_screen.dart';
import 'package:altitude_pack/services/app_persistence_service.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('home actions and navigation bar reach every screen', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: MainNavigationScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Altitude Pack'), findsOneWidget);

    await tester.tap(find.text('Start Packing'));
    await tester.pumpAndSettle();
    expect(find.byType(TemperatureSelectionScreen), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Continue'))
          .onPressed,
      isNull,
    );

    await tester.tap(find.byKey(const ValueKey('navigation-recommendations')));
    await tester.pumpAndSettle();
    expect(find.byType(TemperatureSelectionScreen), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('temperature-band-5_to_15_c')));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Continue'))
          .onPressed,
      isNotNull,
    );

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.byType(RecommendationsScreen), findsOneWidget);
    expect(find.textContaining('Selected range: 5-15°C'), findsOneWidget);
    expect(find.textContaining('typical temperature of 10°C'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('navigation-temperature')));
    await tester.pumpAndSettle();
    expect(find.text('5-15°C'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('navigation-my-list')));
    await tester.pumpAndSettle();
    expect(find.byType(MyPackingListScreen), findsOneWidget);
    expect(find.text('Your list is ready to start'), findsOneWidget);
    expect(find.text('0 of 0 items packed'), findsOneWidget);
    expect(find.text('0%'), findsOneWidget);
    expect(
      tester
          .widget<LinearProgressIndicator>(
            find.byKey(const ValueKey('packed-item-progress')),
          )
          .value,
      0,
    );

    await tester.tap(find.byKey(const ValueKey('navigation-about')));
    await tester.pumpAndSettle();
    expect(find.byType(AboutScreen), findsOneWidget);
    expect(find.textContaining('mountain packing reference'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('navigation-home')));
    await tester.pumpAndSettle();
    expect(find.text('Start Packing'), findsOneWidget);
  });

  testWidgets('search and filters narrow the packing checklist', (
    tester,
  ) async {
    final items = [
      const PackingChecklistItem(
        name: 'Thermal base layer',
        description: 'Keeps you warm.',
        category: PackingCategory.baseLayers,
        isCustom: false,
        isChecked: true,
      ),
      const PackingChecklistItem(
        name: 'Rain shell',
        description: 'Blocks wind and rain.',
        category: PackingCategory.outerLayers,
        isCustom: false,
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: MyPackingListScreen(
          items: items,
          onStartPacking: () {},
          onAddCustomItem: (_, _) => true,
          onEditItem: (_, _, _) => true,
          onRemoveItem: (_) => null,
          onRestoreItem: (_, _) => true,
          onToggleItem: (_) {},
          onReset: () {},
        ),
      ),
    );

    expect(
      tester
          .widget<TextField>(find.byKey(const ValueKey('packing-item-search')))
          .decoration!
          .labelText,
      'Search clothing',
    );
    expect(find.text('1 of 2 items packed'), findsOneWidget);
    expect(find.text('50%'), findsOneWidget);
    expect(find.text('Thermal base layer'), findsOneWidget);
    expect(find.text('Rain shell'), findsOneWidget);

    await tester.tap(find.text('Packed'));
    await tester.pumpAndSettle();
    expect(find.text('Thermal base layer'), findsOneWidget);
    expect(find.text('Rain shell'), findsNothing);
    expect(find.text('1 of 2 items packed'), findsOneWidget);

    await tester.tap(find.text('Unpacked'));
    await tester.pumpAndSettle();
    expect(find.text('Thermal base layer'), findsNothing);
    expect(find.text('Rain shell'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('packing-item-search')),
      'shell',
    );
    await tester.pumpAndSettle();
    expect(find.text('Rain shell'), findsOneWidget);
    expect(find.text('Thermal base layer'), findsNothing);

    await tester.enterText(
      find.byKey(const ValueKey('packing-item-search')),
      'no match',
    );
    await tester.pumpAndSettle();
    expect(find.text('No items match your search or filter.'), findsOneWidget);
    expect(find.text('1 of 2 items packed'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('clear-packing-filters')));
    await tester.pumpAndSettle();
    expect(find.text('Thermal base layer'), findsOneWidget);
    expect(find.text('Rain shell'), findsOneWidget);
  });

  testWidgets('empty checklist remains usable on a compact screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: MyPackingListScreen(
          items: const [],
          onStartPacking: () {},
          onAddCustomItem: (_, _) => true,
          onEditItem: (_, _, _) => true,
          onRemoveItem: (_) => null,
          onRestoreItem: (_, _) => true,
          onToggleItem: (_) {},
          onReset: () {},
        ),
      ),
    );

    expect(find.text('Your list is ready to start'), findsOneWidget);
    expect(find.text('Start Packing'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('generating a checklist keeps custom items until reset', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: MainNavigationScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Start Packing'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('temperature-band-above_15_c')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Generate packing checklist'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('navigation-my-list')));
    await tester.pumpAndSettle();
    expect(find.text('Light moisture-wicking shirt'), findsOneWidget);

    final categoryField = find.byType(DropdownButtonFormField<PackingCategory>);
    await tester.tap(
      find.byKey(
        const ValueKey('edit-checklist-item-Light moisture-wicking shirt'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Edit clothing item'), findsOneWidget);
    await tester.enterText(
      find.byKey(const ValueKey('packing-item-name')),
      'Quick-dry shirt',
    );
    await tester.tap(categoryField);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Accessories').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('submit-packing-item-dialog')));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('checklist-item-Light moisture-wicking shirt')),
      findsNothing,
    );

    await tester.tap(find.byKey(const ValueKey('add-custom-checklist-item')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('submit-packing-item-dialog')));
    await tester.pumpAndSettle();
    expect(find.text('Enter an item name'), findsOneWidget);
    expect(find.text('Choose a category'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('packing-item-name')),
      '   ',
    );
    await tester.tap(find.byKey(const ValueKey('submit-packing-item-dialog')));
    await tester.pumpAndSettle();
    expect(find.text('Enter an item name'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('packing-item-name')),
      'Camera',
    );
    expect(
      tester
          .widget<TextFormField>(
            find.byKey(const ValueKey('packing-item-name')),
          )
          .controller!
          .text,
      'Camera',
    );
    await tester.tap(categoryField);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Footwear').last);
    await tester.pumpAndSettle();
    expect(
      tester.state<FormFieldState<PackingCategory>>(categoryField).value,
      PackingCategory.footwear,
    );
    expect(
      tester
          .widget<TextFormField>(
            find.byKey(const ValueKey('packing-item-name')),
          )
          .controller!
          .text,
      'Camera',
    );
    await tester.tap(find.byKey(const ValueKey('submit-packing-item-dialog')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('packing-item-search')),
      'Camera',
    );
    await tester.pumpAndSettle();
    expect(find.text('Enter an item name'), findsNothing);
    expect(find.text('Choose a category'), findsNothing);
    expect(
      find.byKey(const ValueKey('submit-packing-item-dialog')),
      findsNothing,
    );
    expect(find.byKey(const ValueKey('checklist-item-Camera')), findsOneWidget);
    expect(
      find.byKey(const ValueKey('checklist-category-footwear')),
      findsOneWidget,
    );
    final listScroll = find.descendant(
      of: find.byType(MyPackingListScreen),
      matching: find.byType(Scrollable),
    );

    await tester.tap(find.byKey(const ValueKey('add-custom-checklist-item')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('packing-item-name')),
      '  cAMERA ',
    );
    await tester.tap(categoryField);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Accessories').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('submit-packing-item-dialog')));
    await tester.pumpAndSettle();
    expect(
      find.text('An item with that name is already added.'),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('checklist-item-Camera')), findsOneWidget);
    expect(
      find.byKey(const ValueKey('checklist-category-footwear')),
      findsOneWidget,
    );

    final cameraItem = find.byKey(const ValueKey('checklist-item-Camera'));
    String packedCount() =>
        tester.widget<Text>(find.textContaining('items packed')).data!;
    double progressValue() => tester
        .widget<LinearProgressIndicator>(
          find.byKey(const ValueKey('packed-item-progress')),
        )
        .value!;
    final initialPackedCount = packedCount();
    expect(initialPackedCount, startsWith('0 of '));
    final totalItems = int.parse(
      RegExp(r'^0 of (\d+) items packed$').firstMatch(initialPackedCount)![1]!,
    );
    expect(find.text('0%'), findsOneWidget);
    expect(progressValue(), 0);

    await tester.tap(cameraItem);
    await tester.pump();
    expect(tester.widget<CheckboxListTile>(cameraItem).value, isTrue);
    expect(packedCount(), initialPackedCount.replaceFirst('0 of', '1 of'));
    expect(find.text('${(100 / totalItems).round()}%'), findsOneWidget);
    expect(progressValue(), closeTo(1 / totalItems, 0.0001));

    await tester.tap(cameraItem);
    await tester.pump();
    expect(tester.widget<CheckboxListTile>(cameraItem).value, isFalse);
    expect(packedCount(), initialPackedCount);
    expect(progressValue(), 0);

    await tester.tap(cameraItem);
    await tester.pump();
    expect(tester.widget<CheckboxListTile>(cameraItem).value, isTrue);

    await tester.tap(find.byKey(const ValueKey('edit-checklist-item-Camera')));
    await tester.pumpAndSettle();
    expect(find.text('Edit clothing item'), findsOneWidget);
    expect(
      tester
          .widget<TextFormField>(
            find.byKey(const ValueKey('packing-item-name')),
          )
          .controller!
          .text,
      'Camera',
    );
    expect(
      tester.state<FormFieldState<PackingCategory>>(categoryField).value,
      PackingCategory.footwear,
    );
    await tester.enterText(
      find.byKey(const ValueKey('packing-item-name')),
      'Trail socks',
    );
    await tester.tap(categoryField);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Base Layers').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('submit-packing-item-dialog')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('packing-item-search')),
      '',
    );
    await tester.pumpAndSettle();
    await tester.drag(listScroll.first, const Offset(0, 1000));
    await tester.pumpAndSettle();
    final trailSocksItem = find.byKey(
      const ValueKey('checklist-item-Trail socks'),
    );
    expect(find.text('Trail socks'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('checklist-category-base_layers')),
      findsOneWidget,
    );
    expect(tester.widget<CheckboxListTile>(trailSocksItem).value, isTrue);

    await tester.tap(
      find.byKey(const ValueKey('edit-checklist-item-Trail socks')),
    );
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('packing-item-name')),
      'Quick-dry shirt',
    );
    await tester.tap(find.byKey(const ValueKey('submit-packing-item-dialog')));
    await tester.pumpAndSettle();
    expect(
      find.text('An item with that name is already added.'),
      findsOneWidget,
    );
    expect(find.text('Trail socks'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('navigation-temperature')));
    await tester.pumpAndSettle();
    final temperatureScroll = find.descendant(
      of: find.byType(TemperatureSelectionScreen),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('temperature-band-below_minus_10_c')),
      250,
      scrollable: temperatureScroll.first,
    );
    await tester.drag(temperatureScroll.first, const Offset(0, -250));
    await tester.pumpAndSettle();
    await tester.tap(
      find.byKey(const ValueKey('temperature-band-below_minus_10_c')),
    );
    await tester.pumpAndSettle();
    tester
        .widget<FilledButton>(find.widgetWithText(FilledButton, 'Continue'))
        .onPressed!
        .call();
    await tester.pumpAndSettle();
    tester
        .widget<FilledButton>(
          find.widgetWithText(FilledButton, 'Generate packing checklist'),
        )
        .onPressed!
        .call();
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('navigation-my-list')));
    await tester.pumpAndSettle();
    final searchField = find.byKey(const ValueKey('packing-item-search'));
    await tester.enterText(searchField, 'Heavyweight thermal base layers');
    await tester.pumpAndSettle();
    expect(
      find.byKey(
        const ValueKey('checklist-item-Heavyweight thermal base layers'),
      ),
      findsOneWidget,
    );
    expect(find.text('Light moisture-wicking shirt'), findsNothing);
    await tester.enterText(searchField, 'Quick-dry shirt');
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('checklist-item-Quick-dry shirt')),
      findsOneWidget,
    );
    await tester.enterText(searchField, 'Trail socks');
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('checklist-item-Trail socks')),
      findsOneWidget,
    );
    expect(
      tester
          .widget<CheckboxListTile>(
            find.byKey(const ValueKey('checklist-item-Trail socks')),
          )
          .value,
      isTrue,
    );
    final packedBeforeRemoval = packedCount();
    expect(packedBeforeRemoval, startsWith('1 of '));
    final packedBeforeParts = RegExp(r'^(\d+) of (\d+) items packed$')
        .firstMatch(packedBeforeRemoval)!;
    await tester.tap(
      find.byKey(const ValueKey('remove-checklist-item-Trail socks')),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(
      find.byKey(const ValueKey('checklist-item-Trail socks')),
      findsNothing,
    );
    expect(find.text('Trail socks removed from your list.'), findsOneWidget);
    expect(
      packedCount(),
      '${int.parse(packedBeforeParts[1]!) - 1} of '
      '${int.parse(packedBeforeParts[2]!) - 1} items packed',
    );
    expect(find.text('0%'), findsOneWidget);
    expect(progressValue(), 0);
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('checklist-item-Trail socks')),
      findsOneWidget,
    );
    expect(
      tester
          .widget<CheckboxListTile>(
            find.byKey(const ValueKey('checklist-item-Trail socks')),
          )
          .value,
      isTrue,
    );
    expect(packedCount(), packedBeforeRemoval);
    expect(
      progressValue(),
      closeTo(
        int.parse(packedBeforeParts[1]!) / int.parse(packedBeforeParts[2]!),
        0.0001,
      ),
    );

    await tester.tap(find.byKey(const ValueKey('reset-checklist')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('cancel-checklist-reset')));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('checklist-item-Trail socks')),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const ValueKey('reset-checklist')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('confirm-checklist-reset')));
    await tester.pumpAndSettle();
    expect(find.text('Your list is ready to start'), findsOneWidget);
    expect(find.text('Trail socks'), findsNothing);
    final savedState = await AppPersistenceService().load();
    expect(savedState.temperatureBandId, 'below_minus_10_c');
    expect(savedState.checklistItems, isEmpty);

    await tester.tap(find.byKey(const ValueKey('navigation-recommendations')));
    await tester.pumpAndSettle();
    expect(find.text('Selected range: Below -10°C.'), findsOneWidget);
    expect(find.text('Heavyweight thermal base layers'), findsOneWidget);
  });

  testWidgets('starts a new list when stored data is invalid', (tester) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString('altitude_pack_state', '{invalid json');

    await tester.pumpWidget(const MaterialApp(home: MainNavigationScreen()));
    await tester.pumpAndSettle();
    expect(
      find.text('Saved packing data was invalid. A new list was started.'),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const ValueKey('navigation-my-list')));
    await tester.pumpAndSettle();
    expect(find.text('Your list is ready to start'), findsOneWidget);
    expect(preferences.containsKey('altitude_pack_state'), isFalse);
  });

  testWidgets('restores and saves temperature and checklist state', (
    tester,
  ) async {
    const savedItem = PackingChecklistItem(
      name: 'Insulated gloves',
      description: 'Keeps hands warm.',
      category: PackingCategory.accessories,
      isCustom: true,
      isChecked: true,
    );
    final persistence = AppPersistenceService();
    await persistence.save(
      const PersistedAppState(
        temperatureBandId: '5_to_15_c',
        checklistItems: [savedItem],
      ),
    );

    await tester.pumpWidget(
      MaterialApp(home: MainNavigationScreen(persistence: persistence)),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('navigation-temperature')));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.radio_button_checked), findsOneWidget);

    final temperatureScroll = find.descendant(
      of: find.byType(TemperatureSelectionScreen),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('temperature-band-0_to_5_c')),
      200,
      scrollable: temperatureScroll.first,
    );
    await tester.drag(temperatureScroll.first, const Offset(0, -250));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('temperature-band-0_to_5_c')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('navigation-my-list')));
    await tester.pumpAndSettle();
    expect(find.text('Insulated gloves'), findsOneWidget);
    expect(find.text('1 of 1 items packed'), findsOneWidget);

    await tester.tap(
      find.byKey(const ValueKey('checklist-item-Insulated gloves')),
    );
    await tester.pumpAndSettle();
    final restored = await persistence.load();
    expect(restored.temperatureBandId, '0_to_5_c');
    expect(restored.checklistItems.single.isChecked, isFalse);
  });
}
