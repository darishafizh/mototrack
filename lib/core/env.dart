/// Environment configuration injected at compile time via `--dart-define`.
///
/// Run the app with:
/// ```
/// flutter run \
///   --dart-define=PLACES_API_KEY=your_key_here \
///   --dart-define=MAPS_API_KEY=your_key_here
/// ```
class Env {
  const Env._();

  static const String placesApiKey =
      String.fromEnvironment('PLACES_API_KEY', defaultValue: '');

  static const String mapsApiKey =
      String.fromEnvironment('MAPS_API_KEY', defaultValue: '');

  static bool get hasPlacesKey => placesApiKey.isNotEmpty;
  static bool get hasMapsKey => mapsApiKey.isNotEmpty;
}
