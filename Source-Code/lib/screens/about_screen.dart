import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                Icon(
                  Icons.terrain,
                  size: 56,
                  color: colorScheme.primary,
                  semanticLabel: 'Mountain',
                ),
                const SizedBox(height: AppSpacing.md),
                Semantics(
                  header: true,
                  child: Text(
                    'Altitude Pack',
                    style: theme.textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'A mountain packing reference with practical clothing '
                  'suggestions for a selected temperature range.',
                  style: theme.textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xl),
                Semantics(
                  header: true,
                  child: Text(
                    'Clothing layer basics',
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                const _LayerGuideCard(
                  icon: Icons.checkroom_outlined,
                  title: 'Base layer',
                  description:
                      'Worn next to your skin. Choose a comfortable fabric '
                      'that moves sweat away as you hike.',
                ),
                const _LayerGuideCard(
                  icon: Icons.layers_outlined,
                  title: 'Mid layer',
                  description:
                      'Adds warmth by trapping air. Add or remove it as your '
                      'effort and conditions change.',
                ),
                const _LayerGuideCard(
                  icon: Icons.water_drop_outlined,
                  title: 'Outer layer',
                  description:
                      'A shell helps block wind and precipitation while '
                      'protecting the layers underneath.',
                ),
                const _LayerGuideCard(
                  icon: Icons.hiking_outlined,
                  title: 'Footwear and accessories',
                  description:
                      'Supportive footwear, socks, hats, and gloves protect '
                      'your feet and help manage exposure.',
                ),
                const SizedBox(height: AppSpacing.md),
                _WeatherNote(
                  colorScheme: colorScheme,
                  textTheme: theme.textTheme,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LayerGuideCard extends StatelessWidget {
  const _LayerGuideCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
        title: Semantics(
          header: true,
          child: Text(title, style: Theme.of(context).textTheme.titleMedium),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xs),
          child: Text(description),
        ),
      ),
    );
  }
}

class _WeatherNote extends StatelessWidget {
  const _WeatherNote({required this.colorScheme, required this.textTheme});

  final ColorScheme colorScheme;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: colorScheme.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline, color: colorScheme.onSecondaryContainer),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Use this as a general reference',
                    style: textTheme.titleMedium?.copyWith(
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Recommendations are not a forecast. Actual temperature, '
                    'wind, precipitation, and activity can change what you '
                    'need. Check local conditions and adjust your layers.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
