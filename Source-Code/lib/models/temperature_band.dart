class TemperatureBand {
  const TemperatureBand({
    required this.id,
    required this.label,
    required this.description,
    this.minimumTemperatureCelsius,
    this.maximumTemperatureCelsius,
  }) : assert(
         minimumTemperatureCelsius == null ||
             maximumTemperatureCelsius == null ||
             minimumTemperatureCelsius <= maximumTemperatureCelsius,
       );

  final String id;
  final String label;
  final String description;
  final double? minimumTemperatureCelsius;
  final double? maximumTemperatureCelsius;

  bool contains(double temperatureCelsius) {
    final minimum = minimumTemperatureCelsius;
    final maximum = maximumTemperatureCelsius;

    return (minimum == null || temperatureCelsius >= minimum) &&
        (maximum == null || temperatureCelsius <= maximum);
  }
}
