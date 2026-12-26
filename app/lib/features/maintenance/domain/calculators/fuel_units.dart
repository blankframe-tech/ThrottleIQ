/// Unit conversions for fuel. Everything is stored in metric (৳/litre,
/// km/litre). Riders on miles use US gallons and US mpg, or in the UK litres
/// and UK mpg ([uk]).
class FuelUnits {
  const FuelUnits._();

  static const double kmPerMile = 1.609344;
  static const double litresPerUsGallon = 3.785411784;
  static const double _litresPerUkGallon = 4.54609;

  /// Whether a rider on miles buys fuel the UK way. Set with the km/mi choice
  /// (core/services/unit_choice.dart); no effect for a rider on km.
  static bool uk = false;

  /// Whether fuel volumes and prices read in US gallons, not litres.
  static bool gallons(bool imperial) => imperial && !uk;

  static double volume(double litres, bool imperial) =>
      gallons(imperial) ? litres / litresPerUsGallon : litres;
  static double pricePerVolume(double perLitre, bool imperial) =>
      gallons(imperial) ? pricePerLitreToPerGallon(perLitre) : perLitre;
  static double efficiency(double kmpl, bool imperial) =>
      imperial ? kmPerLitreToMpg(kmpl) : kmpl;

  static double get _litresPerMpgGallon =>
      uk ? _litresPerUkGallon : litresPerUsGallon;

  static double mpgToKmPerLitre(double mpg) =>
      mpg * kmPerMile / _litresPerMpgGallon;
  static double kmPerLitreToMpg(double kmpl) =>
      kmpl * _litresPerMpgGallon / kmPerMile;

  static double pricePerGallonToPerLitre(double perGallon) =>
      perGallon / litresPerUsGallon;
  static double pricePerLitreToPerGallon(double perLitre) =>
      perLitre * litresPerUsGallon;

  /// ৳/km → ৳/mile.
  static double costPerKmToPerMile(double perKm) => perKm * kmPerMile;
}
