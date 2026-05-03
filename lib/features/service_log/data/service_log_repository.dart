import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';

class ServiceLogRepository {
  ServiceLogRepository(this._db);

  final AppDatabase _db;

  Stream<List<ServiceLog>> watchForMotor(int motorId) =>
      _db.watchServiceLogsForMotor(motorId);

  Future<List<ServiceLog>> getForMotor(int motorId) =>
      _db.getServiceLogsForMotor(motorId);

  Future<int> create({
    required int motorId,
    required String type,
    required DateTime date,
    required double odometerAtService,
    String? notes,
    String? shopName,
  }) {
    return _db.insertServiceLog(
      ServiceLogsCompanion(
        motorId: Value(motorId),
        type: Value(type),
        date: Value(date),
        odometerAtService: Value(odometerAtService),
        notes: Value(notes),
        shopName: Value(shopName),
      ),
    );
  }
}
