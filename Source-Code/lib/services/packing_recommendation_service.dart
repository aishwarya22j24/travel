import '../data/temperature_recommendations.dart';
import '../models/clothing_suggestion.dart';
import '../models/temperature_band.dart';

class PackingRecommendationService {
  const PackingRecommendationService();

  List<ClothingSuggestion> recommendationsFor(TemperatureBand band) {
    final suggestions = temperatureRecommendations[band.id];
    if (suggestions == null) {
      throw ArgumentError.value(band.id, 'band.id', 'Unknown temperature band');
    }

    return suggestions;
  }
}
