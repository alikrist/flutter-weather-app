/// MODEL (MVVM)
/// A model is a *data-only* class.
/// WHY? In MVVM we keep UI (widgets) separate from data structures.
/// The UI should not parse JSON directly; it should display a clean model.
class Weather {
  final String city;
  final double temperatureC;
  final double windKph;

  const Weather({
    required this.city,
    required this.temperatureC,
    required this.windKph,
  });
}