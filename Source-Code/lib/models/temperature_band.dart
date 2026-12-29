class TemperatureBand {
  const TemperatureBand({
    required this.id,
    required this.label,
    required this.description,
    this.minimumTemperatureCelsius,
    this.minimumInclusive = true,
    this.maximumTemperatureCelsius,
    this.maximumInclusive = true,
  }) : assert(
         minimumTemperatureCelsius == null ||
             maximumTemperatureCelsius == null ||
             minimumTemperatureCelsius <= maximumTemperatureCelsius,
       );

  final String id;
  final String label;
  final String description;
  final double? minimumTemperatureCelsius;
  final bool minimumInclusive;
  final double? maximumTemperatureCelsius;
  final bool maximumInclusive;

  bool contains(double temperatureCelsius) {
    final minimum = minimumTemperatureCelsius;
    final maximum = maximumTemperatureCelsius;

    final aboveMinimum =
        minimum == null ||
        (minimumInclusive
            ? temperatureCelsius >= minimum
            : temperatureCelsius > minimum);
    final belowMaximum =
        maximum == null ||
        (maximumInclusive
            ? temperatureCelsius <= maximum
            : temperatureCelsius < maximum);

    return aboveMinimum && belowMaximum;
  }
}
