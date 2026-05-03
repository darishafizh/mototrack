import 'package:flutter_test/flutter_test.dart';
import 'package:mototrack/core/location/haversine.dart';

void main() {
  group('haversineKm', () {
    test('returns 0 for identical coordinates', () {
      final d = haversineKm(
        lat1: -6.2,
        lon1: 106.8,
        lat2: -6.2,
        lon2: 106.8,
      );
      expect(d, closeTo(0, 1e-9));
    });

    test('matches a known textbook distance (Jakarta — Bandung ≈ 117 km)', () {
      // Jakarta (Monas) to Bandung (Alun-alun) — well-known reference.
      final d = haversineKm(
        lat1: -6.1751,
        lon1: 106.8650,
        lat2: -6.9218,
        lon2: 107.6072,
      );
      // The straight-line great-circle distance is about 117 km.
      expect(d, closeTo(117, 1));
    });

    test('matches a known textbook distance (NYC — LA ≈ 3940 km)', () {
      final d = haversineKm(
        lat1: 40.7128,
        lon1: -74.0060,
        lat2: 34.0522,
        lon2: -118.2437,
      );
      expect(d, closeTo(3935, 10));
    });

    test('is symmetric', () {
      final ab = haversineKm(
        lat1: -6.2,
        lon1: 106.8,
        lat2: -7.0,
        lon2: 107.6,
      );
      final ba = haversineKm(
        lat1: -7.0,
        lon1: 107.6,
        lat2: -6.2,
        lon2: 106.8,
      );
      expect(ab, closeTo(ba, 1e-9));
    });

    test('returns ~111 km per degree of latitude on the equator', () {
      // 1° of latitude ~ 111.195 km — universally true.
      final d = haversineKm(
        lat1: 0,
        lon1: 0,
        lat2: 1,
        lon2: 0,
      );
      expect(d, closeTo(111.2, 0.5));
    });
  });
}
