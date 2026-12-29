import 'package:material_ui/material_ui.dart';

import '../models/packing_item.dart';

const defaultPackingItems = <PackingItem>[
  PackingItem(
    name: 'Waterproof shell',
    description: 'A windproof outer layer for exposed trails.',
    icon: Icons.water_drop_outlined,
    minimumTemperatureCelsius: -20,
    maximumTemperatureCelsius: 30,
  ),
  PackingItem(
    name: 'Moisture-wicking base layer',
    description: 'Keeps you comfortable while you are on the move.',
    icon: Icons.checkroom_outlined,
    minimumTemperatureCelsius: -20,
    maximumTemperatureCelsius: 8,
  ),
  PackingItem(
    name: 'Insulated jacket',
    description: 'Adds warmth when temperatures drop.',
    icon: Icons.ac_unit,
    minimumTemperatureCelsius: -20,
    maximumTemperatureCelsius: 5,
  ),
  PackingItem(
    name: 'Fleece mid-layer',
    description: 'An easy-to-adjust layer for changing conditions.',
    icon: Icons.layers_outlined,
    minimumTemperatureCelsius: -20,
    maximumTemperatureCelsius: 12,
  ),
  PackingItem(
    name: 'Warm hat and gloves',
    description: 'Protects extremities in chilly mountain weather.',
    icon: Icons.back_hand_outlined,
    minimumTemperatureCelsius: -20,
    maximumTemperatureCelsius: 5,
  ),
  PackingItem(
    name: 'Breathable clothing',
    description: 'Light layers help you stay cool on warmer hikes.',
    icon: Icons.air,
    minimumTemperatureCelsius: 10,
    maximumTemperatureCelsius: 30,
  ),
  PackingItem(
    name: 'Sun protection',
    description: 'Pack sunglasses and sunscreen for exposed trails.',
    icon: Icons.wb_sunny_outlined,
    minimumTemperatureCelsius: 10,
    maximumTemperatureCelsius: 30,
  ),
];
