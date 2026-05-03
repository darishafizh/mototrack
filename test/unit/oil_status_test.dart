import 'package:flutter_test/flutter_test.dart';
import 'package:mototrack/features/service_log/domain/oil_status.dart';

void main() {
  group('computeOilStatus', () {
    test('returns Aman when remaining > 500 KM', () {
      final r = computeOilStatus(
        currentOdometerKm: 1000,
        lastOilChangeKm: 0,
        intervalKm: 2000,
      );
      expect(r.status, OilStatus.aman);
      expect(r.remainingKm, 1000);
    });

    test('returns Segera at exactly 500 KM remaining', () {
      final r = computeOilStatus(
        currentOdometerKm: 1500,
        lastOilChangeKm: 0,
        intervalKm: 2000,
      );
      expect(r.status, OilStatus.segera);
      expect(r.remainingKm, 500);
    });

    test('returns Segera when remaining is between 0 and 500 KM', () {
      final r = computeOilStatus(
        currentOdometerKm: 1700,
        lastOilChangeKm: 0,
        intervalKm: 2000,
      );
      expect(r.status, OilStatus.segera);
      expect(r.remainingKm, 300);
    });

    test('returns Ganti Sekarang at exactly 0 KM remaining', () {
      final r = computeOilStatus(
        currentOdometerKm: 2000,
        lastOilChangeKm: 0,
        intervalKm: 2000,
      );
      expect(r.status, OilStatus.gantiSekarang);
      expect(r.remainingKm, 0);
    });

    test('returns Ganti Sekarang when overdue (remaining < 0)', () {
      final r = computeOilStatus(
        currentOdometerKm: 2500,
        lastOilChangeKm: 0,
        intervalKm: 2000,
      );
      expect(r.status, OilStatus.gantiSekarang);
      expect(r.remainingKm, -500);
    });

    test('uses lastOilChangeKm as the baseline (cumulative odometer)', () {
      // Motor has done 7000 km total, last oil change was at 5000 km,
      // interval is 2500 km. So remaining = 2500 - (7000 - 5000) = 500 km.
      final r = computeOilStatus(
        currentOdometerKm: 7000,
        lastOilChangeKm: 5000,
        intervalKm: 2500,
      );
      expect(r.status, OilStatus.segera);
      expect(r.remainingKm, 500);
    });

    test('handles fresh-from-service motor (Aman with full interval)', () {
      final r = computeOilStatus(
        currentOdometerKm: 5000,
        lastOilChangeKm: 5000,
        intervalKm: 3000,
      );
      expect(r.status, OilStatus.aman);
      expect(r.remainingKm, 3000);
    });

    test('respects custom intervals', () {
      final r = computeOilStatus(
        currentOdometerKm: 3100,
        lastOilChangeKm: 0,
        intervalKm: 3000, // trail/adventure default
      );
      expect(r.status, OilStatus.gantiSekarang);
      expect(r.remainingKm, -100);
    });
  });
}
