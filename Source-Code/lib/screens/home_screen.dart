import 'package:material_ui/material_ui.dart';

import '../services/packing_recommendation_service.dart';
import '../widgets/packing_item_tile.dart';
import '../widgets/temperature_selector_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _recommendationService = const PackingRecommendationService();
  double _temperatureCelsius = 4;

  @override
  Widget build(BuildContext context) {
    final recommendations = _recommendationService.recommendationsFor(
      _temperatureCelsius,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Altitude Pack'),
        leading: const Icon(Icons.terrain),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                'Pack for the mountain.',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                'Choose a temperature to get a practical clothing checklist '
                'for your trip.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 20),
              TemperatureSelectorCard(
                temperatureCelsius: _temperatureCelsius,
                onChanged: (value) {
                  setState(() => _temperatureCelsius = value);
                },
              ),
              const SizedBox(height: 24),
              Text(
                'Recommended to pack',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text('${recommendations.length} items for this temperature'),
              const SizedBox(height: 8),
              for (final item in recommendations) PackingItemTile(item: item),
            ],
          ),
        ),
      ),
    );
  }
}
