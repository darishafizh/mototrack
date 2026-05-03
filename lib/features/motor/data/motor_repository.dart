import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';

class MotorRepository {
  MotorRepository(this._db);

  final AppDatabase _db;

  Stream<List<Motor>> watchAll() => _db.watchAllMotors();

  Future<List<Motor>> getAll() => _db.getAllMotors();

  Future<Motor?> getById(int id) => _db.getMotor(id);

  Future<int> create({
    required String name,
    required String brand,
    required String model,
    required int year,
    required double odometerInitial,
    required double oilChangeInterval,
  }) {
    return _db.insertMotor(
      MotorsCompanion(
        name: Value(name),
        brand: Value(brand),
        model: Value(model),
        year: Value(year),
        odometerInitial: Value(odometerInitial),
        odometerCurrent: Value(odometerInitial),
        oilChangeInterval: Value(oilChangeInterval),
        lastOilChangeKm: Value(odometerInitial),
      ),
    );
  }

  Future<bool> update(Motor motor) => _db.updateMotor(motor);

  Future<int> delete(int id) => _db.deleteMotor(id);

  Future<void> updateOdometer(int motorId, double newOdometer) =>
      _db.updateOdometer(motorId, newOdometer);

  Future<void> recordOilChange({
    required int motorId,
    required double odometerAtChange,
    required DateTime date,
  }) {
    return _db.recordOilChange(
      motorId: motorId,
      odometerAtChange: odometerAtChange,
      date: date,
    );
  }
}
