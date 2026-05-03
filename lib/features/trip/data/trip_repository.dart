import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';

class TripRepository {
  TripRepository(this._db);

  final AppDatabase _db;

  Stream<List<Trip>> watchForMotor(int motorId) =>
      _db.watchTripsForMotor(motorId);

  Future<List<Trip>> getForMotor(int motorId) => _db.getTripsForMotor(motorId);

  Future<int> create({
    required int motorId,
    required DateTime startTime,
    required DateTime endTime,
    required double distanceKm,
    required double startLat,
    required double startLng,
    required double endLat,
    required double endLng,
  }) {
    return _db.insertTrip(
      TripsCompanion(
        motorId: Value(motorId),
        startTime: Value(startTime),
        endTime: Value(endTime),
        distanceKm: Value(distanceKm),
        startLat: Value(startLat),
        startLng: Value(startLng),
        endLat: Value(endLat),
        endLng: Value(endLng),
      ),
    );
  }
}
