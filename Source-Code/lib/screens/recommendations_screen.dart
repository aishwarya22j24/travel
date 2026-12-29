import 'package:material_ui/material_ui.dart';

import '../services/packing_recommendation_service.dart';
import '../theme/app_theme.dart';
import '../widgets/packing_item_tile.dart';

class RecommendationsScreen extends StatelessWidget {
  const RecommendationsScreen({required this.temperatureCelsius, super.key});

  final double temperatureCelsius;

  @override
  Widget build(BuildContext context) {
    final recommendations = const PackingRecommendationService()
        .recommendationsFor(temperatureCelsius);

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
                'Clothing suggestions for a trail temperature of '
                '${temperatureCelsius.round()}°C.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Recommended to pack',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text('${recommendations.length} items for this temperature'),
              const SizedBox(height: AppSpacing.sm),
              for (final item in recommendations) PackingItemTile(item: item),
            ],
          ),
        ),
      ),
    );
  }
}
