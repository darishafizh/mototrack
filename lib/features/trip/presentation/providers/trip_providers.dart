import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../app/providers.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/location/haversine.dart';

/// All trips for the currently-selected motor, ordered by start time DESC.
final tripsForMotorProvider =
    StreamProvider.family<List<Trip>, int>((ref, motorId) {
  return ref.watch(tripRepositoryProvider).watchForMotor(motorId);
});

/// Snapshot of an in-progress trip while the user has the trip screen open.
class ActiveTripState {
  ActiveTripState({
    required this.startTime,
    required this.distanceKm,
    required this.startLat,
    required this.startLng,
    required this.lastLat,
    required this.lastLng,
  });

  final DateTime startTime;
  final double distanceKm;
  final double startLat;
  final double startLng;
  final double lastLat;
  final double lastLng;

  ActiveTripState copyWith({
    double? distanceKm,
    double? lastLat,
    double? lastLng,
  }) {
    return ActiveTripState(
      startTime: startTime,
      distanceKm: distanceKm ?? this.distanceKm,
      startLat: startLat,
      startLng: startLng,
      lastLat: lastLat ?? this.lastLat,
      lastLng: lastLng ?? this.lastLng,
    );
  }
}

class ActiveTripController extends StateNotifier<ActiveTripState?> {
  ActiveTripController(this._ref) : super(null);

  final Ref _ref;
  StreamSubscription<Position>? _subscription;

  /// Begins recording a trip. Throws if location permission cannot be
  /// obtained.
  Future<void> start() async {
    if (state != null) return;

    final location = _ref.read(locationServiceProvider);
    final hasPermission = await location.ensurePermission();
    if (!hasPermission) {
      throw StateError(
        'Izin lokasi diperlukan untuk merekam perjalanan.',
      );
    }

    final initial = await location.getCurrentPosition();
    state = ActiveTripState(
      startTime: DateTime.now(),
      distanceKm: 0,
      startLat: initial.latitude,
      startLng: initial.longitude,
      lastLat: initial.latitude,
      lastLng: initial.longitude,
    );

    _subscription = location.positionStream(distanceFilterMeters: 5).listen(
      (position) {
        final current = state;
        if (current == null) return;

        final delta = haversineKm(
          lat1: current.lastLat,
          lon1: current.lastLng,
          lat2: position.latitude,
          lon2: position.longitude,
        );

        // Filter out tiny GPS jitter (< 5 m).
        if (delta < 0.005) return;

        state = current.copyWith(
          distanceKm: current.distanceKm + delta,
          lastLat: position.latitude,
          lastLng: position.longitude,
        );
      },
    );
  }

  /// Stops the active trip and persists it. Returns the saved trip ID and
  /// the new motor odometer reading.
  Future<({int tripId, double newOdometer})> stop({
    required int motorId,
  }) async {
    final current = state;
    if (current == null) {
      throw StateError('No active trip.');
    }

    await _subscription?.cancel();
    _subscription = null;

    final endTime = DateTime.now();
    final tripRepo = _ref.read(tripRepositoryProvider);
    final motorRepo = _ref.read(motorRepositoryProvider);

    final tripId = await tripRepo.create(
      motorId: motorId,
      startTime: current.startTime,
      endTime: endTime,
      distanceKm: current.distanceKm,
      startLat: current.startLat,
      startLng: current.startLng,
      endLat: current.lastLat,
      endLng: current.lastLng,
    );

    final motor = await motorRepo.getById(motorId);
    final newOdometer =
        (motor?.odometerCurrent ?? 0) + current.distanceKm;
    await motorRepo.updateOdometer(motorId, newOdometer);

    state = null;
    return (tripId: tripId, newOdometer: newOdometer);
  }

  Future<void> cancel() async {
    await _subscription?.cancel();
    _subscription = null;
    state = null;
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}

final activeTripControllerProvider =
    StateNotifierProvider<ActiveTripController, ActiveTripState?>((ref) {
  return ActiveTripController(ref);
});
