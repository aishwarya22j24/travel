import 'package:material_ui/material_ui.dart';

import '../data/temperature_bands.dart';
import '../models/temperature_band.dart';
import '../theme/app_theme.dart';
import '../widgets/temperature_band_card.dart';

class TemperatureSelectionScreen extends StatelessWidget {
  const TemperatureSelectionScreen({
    required this.selectedBand,
    required this.onBandSelected,
    required this.onContinue,
    super.key,
  });

  final TemperatureBand? selectedBand;
  final ValueChanged<TemperatureBand> onBandSelected;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Temperature')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  children: [
                    Text(
                      'Choose a temperature range',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Select the range that best matches the conditions on '
                      'your trip.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    for (final band in defaultTemperatureBands)
                      TemperatureBandCard(
                        band: band,
                        isSelected: selectedBand?.id == band.id,
                        onSelected: () => onBandSelected(band),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.xs,
                  AppSpacing.lg,
                  AppSpacing.md,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: selectedBand == null ? null : onContinue,
                    child: const Text('Continue'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
