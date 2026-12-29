import 'package:material_ui/material_ui.dart';

import '../models/temperature_band.dart';
import '../models/packing_category.dart';
import '../services/packing_recommendation_service.dart';
import '../theme/app_theme.dart';
import '../widgets/clothing_suggestion_tile.dart';

class RecommendationsScreen extends StatelessWidget {
  const RecommendationsScreen({required this.temperatureBand, super.key});

  final TemperatureBand? temperatureBand;

  @override
  Widget build(BuildContext context) {
    final band = temperatureBand;
    if (band == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Recommendations')),
        body: const Center(
          child: Text('Choose a temperature range before continuing.'),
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
      ),
    );
  }
}
