import 'package:material_ui/material_ui.dart';

import '../models/packing_category.dart';
import '../models/packing_item.dart';

const defaultPackingItems = <PackingItem>[
  PackingItem(
    name: 'Waterproof shell',
    description: 'A windproof outer layer for exposed trails.',
    category: PackingCategory.outerLayers,
    icon: Icons.water_drop_outlined,
    minimumTemperatureCelsius: -20,
    maximumTemperatureCelsius: 30,
  ),
  PackingItem(
    name: 'Moisture-wicking base layer',
    description: 'Keeps you comfortable while you are on the move.',
    category: PackingCategory.baseLayers,
    icon: Icons.checkroom_outlined,
    minimumTemperatureCelsius: -20,
    maximumTemperatureCelsius: 8,
  ),
  PackingItem(
    name: 'Insulated jacket',
    description: 'Adds warmth when temperatures drop.',
    category: PackingCategory.midLayers,
    icon: Icons.ac_unit,
    minimumTemperatureCelsius: -20,
    maximumTemperatureCelsius: 5,
  ),
  PackingItem(
    name: 'Fleece mid-layer',
    description: 'An easy-to-adjust layer for changing conditions.',
    category: PackingCategory.midLayers,
    icon: Icons.layers_outlined,
    minimumTemperatureCelsius: -20,
    maximumTemperatureCelsius: 12,
  ),
  PackingItem(
    name: 'Warm hat and gloves',
    description: 'Protects extremities in chilly mountain weather.',
    category: PackingCategory.accessories,
    icon: Icons.back_hand_outlined,
    minimumTemperatureCelsius: -20,
    maximumTemperatureCelsius: 5,
  ),
  PackingItem(
    name: 'Breathable clothing',
    description: 'Light layers help you stay cool on warmer hikes.',
    category: PackingCategory.baseLayers,
    icon: Icons.air,
    minimumTemperatureCelsius: 10,
    maximumTemperatureCelsius: 30,
  ),
  PackingItem(
    name: 'Sun protection',
    description: 'Pack sunglasses and sunscreen for exposed trails.',
    category: PackingCategory.accessories,
    icon: Icons.wb_sunny_outlined,
    minimumTemperatureCelsius: 10,
    maximumTemperatureCelsius: 30,
  ),
];
