import 'package:drift/drift.dart';

class Motors extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 60)();
  TextColumn get brand => text().withLength(min: 1, max: 60)();
  TextColumn get model => text().withLength(min: 1, max: 60)();
  IntColumn get year => integer()();

  /// KM when the user registered the motor.
  RealColumn get odometerInitial => real().withDefault(const Constant(0))();

  /// Accumulated total odometer (initial + sum of trip distances).
  RealColumn get odometerCurrent => real().withDefault(const Constant(0))();

  /// Oil change interval in KM.
  RealColumn get oilChangeInterval => real().withDefault(const Constant(2000))();

  /// Odometer reading at the last oil change.
  RealColumn get lastOilChangeKm => real().withDefault(const Constant(0))();

  /// Date of the last oil change.
  DateTimeColumn get lastOilChangeDate => dateTime().nullable()();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}

class Trips extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get motorId =>
      integer().customConstraint('NOT NULL REFERENCES motors(id) ON DELETE CASCADE')();
  DateTimeColumn get startTime => dateTime()();
  DateTimeColumn get endTime => dateTime()();
  RealColumn get distanceKm => real()();
  RealColumn get startLat => real()();
  RealColumn get startLng => real()();
  RealColumn get endLat => real()();
  RealColumn get endLng => real()();
}

class ServiceLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get motorId =>
      integer().customConstraint('NOT NULL REFERENCES motors(id) ON DELETE CASCADE')();

  /// "oil_change", "tune_up", "other".
  TextColumn get type => text().withLength(min: 1, max: 30)();
  DateTimeColumn get date => dateTime()();
  RealColumn get odometerAtService => real()();
  TextColumn get notes => text().nullable()();
  TextColumn get shopName => text().nullable()();
}
