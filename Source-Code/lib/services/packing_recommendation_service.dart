import '../data/temperature_recommendations.dart';
import '../models/clothing_suggestion.dart';
import '../models/temperature_band.dart';

class PackingRecommendationService {
  const PackingRecommendationService({
    this.recommendationsByBand = temperatureRecommendations,
  });

  final Map<String, List<ClothingSuggestion>> recommendationsByBand;

  List<ClothingSuggestion> recommendationsFor(TemperatureBand band) {
    final suggestions = recommendationsByBand[band.id];
    if (suggestions == null) {
      throw ArgumentError.value(band.id, 'band.id', 'Unknown temperature band');
    }

    final seenNames = <String>{};
    return List<ClothingSuggestion>.unmodifiable(
      suggestions.where((suggestion) {
        final normalizedName = suggestion.name.trim().toLowerCase().replaceAll(
          RegExp(r'\s+'),
          ' ',
        );
        return seenNames.add(normalizedName);
      }),
    );
  }
}
