import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:altitude_pack/models/packing_category.dart';
import 'package:altitude_pack/models/packing_checklist_item.dart';
import 'package:altitude_pack/services/app_persistence_service.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('round-trips the temperature band and checklist JSON', () async {
    final service = AppPersistenceService();
    const savedState = PersistedAppState(
      temperatureBandId: 'below_minus_10_c',
      checklistItems: [
        PackingChecklistItem(
          name: 'Warm socks',
          description: 'Insulate feet.',
          category: PackingCategory.footwear,
          isCustom: true,
          isChecked: true,
        ),
      ],
    );

    await service.save(savedState);
    final restored = await service.load();

    expect(restored.temperatureBandId, savedState.temperatureBandId);
    expect(restored.checklistItems, hasLength(1));
    expect(restored.checklistItems.single.name, 'Warm socks');
    expect(restored.checklistItems.single.category, PackingCategory.footwear);
    expect(restored.checklistItems.single.isCustom, isTrue);
    expect(restored.checklistItems.single.isChecked, isTrue);
  });

  test('rejects invalid serialized checklist categories', () async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      'altitude_pack_state',
      '{"checklistItems":[{"name":"Item","description":"","category":"other",'
          '"isCustom":true}]}',
    );

    expect(AppPersistenceService().load(), throwsFormatException);
  });
}
