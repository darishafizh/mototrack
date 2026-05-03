/// Represents a motorcycle repair shop returned from the Google Places API.
class Bengkel {
  const Bengkel({
    required this.placeId,
    required this.name,
    required this.lat,
    required this.lng,
    required this.distanceKm,
    this.rating,
    this.userRatingsTotal,
    this.openNow,
    this.vicinity,
  });

  final String placeId;
  final String name;
  final double lat;
  final double lng;
  final double distanceKm;
  final double? rating;
  final int? userRatingsTotal;
  final bool? openNow;
  final String? vicinity;
}
