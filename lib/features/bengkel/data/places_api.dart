import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../core/env.dart';
import '../../../core/location/haversine.dart';
import '../domain/bengkel.dart';

/// Thin wrapper around the Google Places "Nearby Search" endpoint.
///
/// Requires [Env.placesApiKey] to be set via `--dart-define=PLACES_API_KEY=...`.
class PlacesApi {
  PlacesApi({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const _baseUrl =
      'https://maps.googleapis.com/maps/api/place/nearbysearch/json';

  /// Searches for motorcycle repair shops within [radiusMeters] of the given
  /// location. Defaults to 5 km per the product spec.
  Future<List<Bengkel>> searchBengkel({
    required double lat,
    required double lng,
    int radiusMeters = 5000,
  }) async {
    if (!Env.hasPlacesKey) {
      throw const PlacesApiException(
        'PLACES_API_KEY is not configured. Pass --dart-define=PLACES_API_KEY=... when running the app.',
      );
    }

    final uri = Uri.parse(_baseUrl).replace(queryParameters: {
      'location': '$lat,$lng',
      'radius': radiusMeters.toString(),
      'keyword': 'bengkel motor',
      'type': 'car_repair',
      'key': Env.placesApiKey,
    });

    final response = await _client.get(uri);
    if (response.statusCode != 200) {
      throw PlacesApiException(
        'Places API returned HTTP ${response.statusCode}',
      );
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final status = body['status'] as String? ?? 'UNKNOWN';
    if (status != 'OK' && status != 'ZERO_RESULTS') {
      throw PlacesApiException(
        'Places API returned status: $status — ${body['error_message'] ?? ''}',
      );
    }

    final results = (body['results'] as List? ?? const [])
        .cast<Map<String, dynamic>>();

    return results.map((r) {
      final geometry = r['geometry'] as Map<String, dynamic>?;
      final location = geometry?['location'] as Map<String, dynamic>?;
      final placeLat = (location?['lat'] as num?)?.toDouble() ?? 0;
      final placeLng = (location?['lng'] as num?)?.toDouble() ?? 0;
      final openingHours = r['opening_hours'] as Map<String, dynamic>?;

      return Bengkel(
        placeId: r['place_id'] as String? ?? '',
        name: r['name'] as String? ?? 'Bengkel',
        lat: placeLat,
        lng: placeLng,
        distanceKm: haversineKm(
          lat1: lat,
          lon1: lng,
          lat2: placeLat,
          lon2: placeLng,
        ),
        rating: (r['rating'] as num?)?.toDouble(),
        userRatingsTotal: (r['user_ratings_total'] as num?)?.toInt(),
        openNow: openingHours?['open_now'] as bool?,
        vicinity: r['vicinity'] as String?,
      );
    }).toList()
      ..sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
  }

  void dispose() => _client.close();
}

class PlacesApiException implements Exception {
  const PlacesApiException(this.message);
  final String message;

  @override
  String toString() => 'PlacesApiException: $message';
}
