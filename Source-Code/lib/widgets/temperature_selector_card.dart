import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class TemperatureSelectorCard extends StatelessWidget {
  const TemperatureSelectorCard({
    required this.temperatureCelsius,
    required this.onChanged,
    super.key,
  });

  final double temperatureCelsius;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Trail temperature',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                const Icon(Icons.thermostat, size: 30),
                const SizedBox(width: 8),
                Text(
                  '${temperatureCelsius.round()}°C',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ],
            ),
            Slider(
              value: temperatureCelsius,
              min: -20,
              max: 30,
              divisions: 50,
              label: '${temperatureCelsius.round()}°C',
              onChanged: onChanged,
            ),
            const Text(
              'Drag to see what to pack for the expected temperature.',
            ),
          ],
        ),
      ),
    );
  }
}
