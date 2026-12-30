import 'package:material_ui/material_ui.dart';

import '../models/clothing_suggestion.dart';
import '../models/temperature_band.dart';
import '../models/packing_category.dart';
import '../services/packing_recommendation_service.dart';
import '../theme/app_theme.dart';
import '../widgets/clothing_suggestion_tile.dart';

class RecommendationsScreen extends StatelessWidget {
  const RecommendationsScreen({
    required this.temperatureBand,
    required this.onGenerateChecklist,
    super.key,
  });

  final TemperatureBand? temperatureBand;
  final ValueChanged<List<ClothingSuggestion>> onGenerateChecklist;

  @override
  Widget build(BuildContext context) {
    final band = temperatureBand;
    if (band == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Recommendations')),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.thermostat_outlined,
                  size: 48,
                  color: Theme.of(context).colorScheme.primary,
                  semanticLabel: 'No temperature range selected',
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Choose a temperature range',
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.sm),
                const Text(
                  'Choose a temperature range before continuing.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      );
    }

    final recommendations = const PackingRecommendationService()
        .recommendationsFor(band);
    final temperatureCelsius = band.representativeTemperatureCelsius;
    final temperatureLabel =
        temperatureCelsius == temperatureCelsius.roundToDouble()
        ? '${temperatureCelsius.round()}°C'
        : '$temperatureCelsius°C';

    return Scaffold(
      appBar: AppBar(title: const Text('Recommendations')),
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
                      'Pack for the mountain.',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Selected range: ${band.label}.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Recommendations use a typical temperature of '
                      '$temperatureLabel.',
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      'Recommended to pack',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    for (final category in PackingCategory.values)
                      if (recommendations.any(
                        (suggestion) => suggestion.category == category,
                      )) ...[
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          category.label,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        for (final suggestion in recommendations.where(
                          (suggestion) => suggestion.category == category,
                        ))
                          ClothingSuggestionTile(suggestion: suggestion),
                      ],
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
                  child: FilledButton.icon(
                    key: const ValueKey('generate-packing-checklist'),
                    onPressed: () {
                      onGenerateChecklist(recommendations);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Checklist generated. Your custom items were kept.',
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.playlist_add_check),
                    label: const Text('Generate packing checklist'),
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
