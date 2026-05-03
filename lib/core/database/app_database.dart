import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3_flutter_libs/sqlite3_flutter_libs.dart';

import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Motors, Trips, ServiceLogs])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// Constructor that takes a custom executor — useful for tests
  /// (in-memory database).
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
        onUpgrade: (m, from, to) async {
          // Future migrations go here. For schemaVersion bumps add steps.
        },
        beforeOpen: (details) async {
          // Enforce foreign keys for cascading deletes.
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  // ---- Motor queries ----

  Future<List<Motor>> getAllMotors() => select(motors).get();

  Stream<List<Motor>> watchAllMotors() =>
      (select(motors)..orderBy([(m) => OrderingTerm.asc(m.id)])).watch();

  Future<Motor?> getMotor(int id) =>
      (select(motors)..where((m) => m.id.equals(id))).getSingleOrNull();

  Future<int> insertMotor(MotorsCompanion motor) =>
      into(motors).insert(motor);

  Future<bool> updateMotor(Motor motor) => update(motors).replace(motor);

  Future<int> deleteMotor(int id) =>
      (delete(motors)..where((m) => m.id.equals(id))).go();

  Future<void> updateOdometer(int motorId, double newOdometer) async {
    await (update(motors)..where((m) => m.id.equals(motorId))).write(
      MotorsCompanion(odometerCurrent: Value(newOdometer)),
    );
  }

  Future<void> recordOilChange({
    required int motorId,
    required double odometerAtChange,
    required DateTime date,
  }) async {
    await (update(motors)..where((m) => m.id.equals(motorId))).write(
      MotorsCompanion(
        lastOilChangeKm: Value(odometerAtChange),
        lastOilChangeDate: Value(date),
      ),
    );
  }

  // ---- Trip queries ----

  Future<int> insertTrip(TripsCompanion trip) => into(trips).insert(trip);

  Stream<List<Trip>> watchTripsForMotor(int motorId) =>
      (select(trips)
            ..where((t) => t.motorId.equals(motorId))
            ..orderBy([(t) => OrderingTerm.desc(t.startTime)]))
          .watch();

  Future<List<Trip>> getTripsForMotor(int motorId) =>
      (select(trips)
            ..where((t) => t.motorId.equals(motorId))
            ..orderBy([(t) => OrderingTerm.desc(t.startTime)]))
          .get();

  // ---- Service Log queries ----

  Future<int> insertServiceLog(ServiceLogsCompanion log) =>
      into(serviceLogs).insert(log);

  Stream<List<ServiceLog>> watchServiceLogsForMotor(int motorId) =>
      (select(serviceLogs)
            ..where((s) => s.motorId.equals(motorId))
            ..orderBy([(s) => OrderingTerm.desc(s.date)]))
          .watch();

  Future<List<ServiceLog>> getServiceLogsForMotor(int motorId) =>
      (select(serviceLogs)
            ..where((s) => s.motorId.equals(motorId))
            ..orderBy([(s) => OrderingTerm.desc(s.date)]))
          .get();
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'mototrack.sqlite'));

    if (Platform.isAndroid) {
      await applyWorkaroundToOpenSqlite3OnOldAndroidVersions();
    }

    return NativeDatabase.createInBackground(file);
  });
}
