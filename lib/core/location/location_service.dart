import 'package:geolocator/geolocator.dart';

/// Thin wrapper around [Geolocator] so the rest of the app does not depend
/// on the package directly. Makes mocking in tests easier.
class LocationService {
  /// Ensures the user has granted location permission and that the device
  /// has location services enabled.
  ///
  /// Returns `true` on success. The caller is responsible for surfacing a
  /// rationale UI when this returns `false`.
  Future<bool> ensurePermission() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  /// Fetches a single high-accuracy location.
  Future<Position> getCurrentPosition() {
    return Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );
  }

  /// Subscribes to a continuous stream of location updates suitable for
  /// active trip tracking. Emits roughly every 5 seconds (or when the
  /// device has moved more than [distanceFilterMeters]).
  Stream<Position> positionStream({int distanceFilterMeters = 5}) {
    return Geolocator.getPositionStream(
      locationSettings: LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: distanceFilterMeters,
      ),
    );
  }
}
