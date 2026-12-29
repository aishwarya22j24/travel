import '../models/temperature_band.dart';

const defaultTemperatureBands = <TemperatureBand>[
  TemperatureBand(
    id: 'above_15_c',
    label: 'Above 15°C',
    description: 'Strictly above 15°C; 15°C belongs to the 5-15°C band.',
    representativeTemperatureCelsius: 20,
    minimumTemperatureCelsius: 15,
    minimumInclusive: false,
  ),
  TemperatureBand(
    id: '5_to_15_c',
    label: '5-15°C',
    description: 'From 5°C through 15°C, including both endpoints.',
    representativeTemperatureCelsius: 10,
    minimumTemperatureCelsius: 5,
    maximumTemperatureCelsius: 15,
  ),
  TemperatureBand(
    id: '0_to_5_c',
    label: '0-5°C',
    description: 'Includes 0°C and excludes 5°C; 5°C is in 5-15°C.',
    representativeTemperatureCelsius: 2.5,
    minimumTemperatureCelsius: 0,
    maximumTemperatureCelsius: 5,
    maximumInclusive: false,
  ),
  TemperatureBand(
    id: 'minus_10_to_0_c',
    label: '-10-0°C',
    description: 'Includes -10°C and excludes 0°C; 0°C is in 0-5°C.',
    representativeTemperatureCelsius: -5,
    minimumTemperatureCelsius: -10,
    maximumTemperatureCelsius: 0,
    maximumInclusive: false,
  ),
  TemperatureBand(
    id: 'below_minus_10_c',
    label: 'Below -10°C',
    description: 'Strictly below -10°C; -10°C belongs to the -10-0°C band.',
    representativeTemperatureCelsius: -15,
    maximumTemperatureCelsius: -10,
    maximumInclusive: false,
  ),
];
