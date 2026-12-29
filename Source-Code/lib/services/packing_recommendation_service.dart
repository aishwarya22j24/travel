import '../data/default_packing_items.dart';
import '../models/packing_item.dart';

class PackingRecommendationService {
  const PackingRecommendationService();

  List<PackingItem> recommendationsFor(double temperatureCelsius) {
    return defaultPackingItems
        .where((item) => item.isRecommendedAt(temperatureCelsius))
        .toList(growable: false);
  }
}
