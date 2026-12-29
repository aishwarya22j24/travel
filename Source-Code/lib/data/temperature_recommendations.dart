import 'package:material_ui/material_ui.dart';

import '../models/clothing_suggestion.dart';
import '../models/packing_category.dart';

const temperatureRecommendations = <String, List<ClothingSuggestion>>{
  'above_15_c': [
    ClothingSuggestion(
      name: 'Light moisture-wicking shirt',
      description: 'Choose a breathable short- or long-sleeve base layer.',
      category: PackingCategory.baseLayers,
      icon: Icons.checkroom_outlined,
    ),
    ClothingSuggestion(
      name: 'Light hiking trousers or shorts',
      description: 'Pick quick-drying bottoms suited to the trail.',
      category: PackingCategory.baseLayers,
      icon: Icons.air,
    ),
    ClothingSuggestion(
      name: 'Packable rain shell',
      description: 'Mountain weather can change quickly, even in warmth.',
      category: PackingCategory.outerLayers,
      icon: Icons.water_drop_outlined,
    ),
    ClothingSuggestion(
      name: 'Breathable trail shoes',
      description: 'Use grippy footwear appropriate for the route.',
      category: PackingCategory.footwear,
      icon: Icons.hiking,
    ),
    ClothingSuggestion(
      name: 'Sun hat and sunglasses',
      description: 'Protect your face and eyes on exposed terrain.',
      category: PackingCategory.accessories,
      icon: Icons.wb_sunny_outlined,
    ),
  ],
  '5_to_15_c': [
    ClothingSuggestion(
      name: 'Long-sleeve base layer',
      description: 'A wicking layer stays comfortable as effort changes.',
      category: PackingCategory.baseLayers,
      icon: Icons.checkroom_outlined,
    ),
    ClothingSuggestion(
      name: 'Light hiking trousers',
      description: 'Long trousers add coverage on cool or brushy trails.',
      category: PackingCategory.baseLayers,
      icon: Icons.air,
    ),
    ClothingSuggestion(
      name: 'Fleece mid-layer',
      description: 'Add or remove warmth as you climb or rest.',
      category: PackingCategory.midLayers,
      icon: Icons.layers_outlined,
    ),
    ClothingSuggestion(
      name: 'Waterproof wind shell',
      description: 'A light shell helps block wind and passing showers.',
      category: PackingCategory.outerLayers,
      icon: Icons.water_drop_outlined,
    ),
    ClothingSuggestion(
      name: 'Hiking shoes and warm socks',
      description: 'Choose supportive footwear with comfortable socks.',
      category: PackingCategory.footwear,
      icon: Icons.hiking,
    ),
    ClothingSuggestion(
      name: 'Light hat',
      description: 'A thin beanie is useful during breaks or in wind.',
      category: PackingCategory.accessories,
      icon: Icons.back_hand_outlined,
    ),
  ],
  '0_to_5_c': [
    ClothingSuggestion(
      name: 'Thermal base layer',
      description: 'Wear a close-fitting, moisture-wicking top and bottom.',
      category: PackingCategory.baseLayers,
      icon: Icons.checkroom_outlined,
    ),
    ClothingSuggestion(
      name: 'Warm fleece',
      description: 'Use a mid-layer you can vent while moving.',
      category: PackingCategory.midLayers,
      icon: Icons.layers_outlined,
    ),
    ClothingSuggestion(
      name: 'Insulated jacket',
      description: 'Carry extra insulation for stops and exposed ridges.',
      category: PackingCategory.midLayers,
      icon: Icons.ac_unit,
    ),
    ClothingSuggestion(
      name: 'Waterproof outer shell',
      description: 'Wear a windproof shell over your insulating layers.',
      category: PackingCategory.outerLayers,
      icon: Icons.water_drop_outlined,
    ),
    ClothingSuggestion(
      name: 'Water-resistant hiking boots',
      description: 'Pair supportive boots with warm wool-blend socks.',
      category: PackingCategory.footwear,
      icon: Icons.hiking,
    ),
    ClothingSuggestion(
      name: 'Warm hat and gloves',
      description: 'Cover your ears and hands, especially during breaks.',
      category: PackingCategory.accessories,
      icon: Icons.back_hand_outlined,
    ),
  ],
  'minus_10_to_0_c': [
    ClothingSuggestion(
      name: 'Midweight thermal base layers',
      description: 'Cover your torso and legs with moisture-wicking layers.',
      category: PackingCategory.baseLayers,
      icon: Icons.checkroom_outlined,
    ),
    ClothingSuggestion(
      name: 'Fleece plus insulated jacket',
      description: 'Layer insulation so you can adjust it to your effort.',
      category: PackingCategory.midLayers,
      icon: Icons.ac_unit,
    ),
    ClothingSuggestion(
      name: 'Windproof waterproof shell',
      description: 'Protect insulating layers from wind, snow, and wet.',
      category: PackingCategory.outerLayers,
      icon: Icons.water_drop_outlined,
    ),
    ClothingSuggestion(
      name: 'Insulated waterproof boots',
      description: 'Wear winter-ready boots with warm, non-cotton socks.',
      category: PackingCategory.footwear,
      icon: Icons.hiking,
    ),
    ClothingSuggestion(
      name: 'Insulated gloves and beanie',
      description: 'Bring warm handwear and a hat that covers your ears.',
      category: PackingCategory.accessories,
      icon: Icons.back_hand_outlined,
    ),
    ClothingSuggestion(
      name: 'Neck gaiter',
      description: 'Cover exposed skin when wind chill picks up.',
      category: PackingCategory.accessories,
      icon: Icons.face_3_outlined,
    ),
  ],
  'below_minus_10_c': [
    ClothingSuggestion(
      name: 'Heavyweight thermal base layers',
      description: 'Use warm, moisture-wicking layers and avoid cotton.',
      category: PackingCategory.baseLayers,
      icon: Icons.checkroom_outlined,
    ),
    ClothingSuggestion(
      name: 'Fleece and expedition insulation',
      description: 'Layer substantial insulation for cold stops and wind.',
      category: PackingCategory.midLayers,
      icon: Icons.ac_unit,
    ),
    ClothingSuggestion(
      name: 'Protective winter shell',
      description: 'Choose windproof outerwear that sheds snow and wet.',
      category: PackingCategory.outerLayers,
      icon: Icons.water_drop_outlined,
    ),
    ClothingSuggestion(
      name: 'Insulated winter boots',
      description: 'Use warm, weatherproof boots with roomy wool socks.',
      category: PackingCategory.footwear,
      icon: Icons.hiking,
    ),
    ClothingSuggestion(
      name: 'Insulated mittens and balaclava',
      description: 'Cover hands, head, neck, and face from severe cold.',
      category: PackingCategory.accessories,
      icon: Icons.back_hand_outlined,
    ),
    ClothingSuggestion(
      name: 'Warm spare socks',
      description: 'Pack a dry pair in case your first pair gets damp.',
      category: PackingCategory.accessories,
      icon: Icons.dry_cleaning_outlined,
    ),
  ],
};
