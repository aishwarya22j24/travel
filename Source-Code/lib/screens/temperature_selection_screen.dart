import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/temperature_selector_card.dart';

class TemperatureSelectionScreen extends StatelessWidget {
  const TemperatureSelectionScreen({
    required this.temperatureCelsius,
    required this.onTemperatureChanged,
    super.key,
  });

  final double temperatureCelsius;
  final ValueChanged<double> onTemperatureChanged;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Temperature')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              Text(
                'Set your trail temperature',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Recommendations update to match the conditions you expect.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: AppSpacing.lg),
              TemperatureSelectorCard(
                temperatureCelsius: temperatureCelsius,
                onChanged: onTemperatureChanged,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
