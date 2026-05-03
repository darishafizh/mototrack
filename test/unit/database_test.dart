import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mototrack/core/database/app_database.dart';
import 'package:mototrack/features/motor/data/motor_repository.dart';
import 'package:mototrack/features/service_log/data/service_log_repository.dart';
import 'package:mototrack/features/trip/data/trip_repository.dart';

void main() {
  late AppDatabase db;
  late MotorRepository motors;
  late TripRepository trips;
  late ServiceLogRepository services;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    motors = MotorRepository(db);
    trips = TripRepository(db);
    services = ServiceLogRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('inserts and retrieves a motor', () async {
    final id = await motors.create(
      name: 'Sigit',
      brand: 'Honda',
      model: 'Beat',
      year: 2022,
      odometerInitial: 12345,
      oilChangeInterval: 2000,
    );
    final motor = await motors.getById(id);
    expect(motor, isNotNull);
    expect(motor!.name, 'Sigit');
    expect(motor.odometerCurrent, 12345);
    expect(motor.oilChangeInterval, 2000);
    expect(motor.lastOilChangeKm, 12345);
  });

  test('updateOdometer updates only the odometerCurrent field', () async {
    final id = await motors.create(
      name: 'M1',
      brand: 'Yamaha',
      model: 'NMAX',
      year: 2024,
      odometerInitial: 1000,
      oilChangeInterval: 2500,
    );
    await motors.updateOdometer(id, 1234.5);
    final motor = await motors.getById(id);
    expect(motor!.odometerCurrent, 1234.5);
    expect(motor.odometerInitial, 1000);
  });

  test('inserts a trip and reads it back for the right motor', () async {
    final id = await motors.create(
      name: 'M',
      brand: 'B',
      model: 'M',
      year: 2024,
      odometerInitial: 0,
      oilChangeInterval: 2000,
    );
    await trips.create(
      motorId: id,
      startTime: DateTime(2025, 1, 1, 8),
      endTime: DateTime(2025, 1, 1, 8, 30),
      distanceKm: 12.34,
      startLat: -6.2,
      startLng: 106.8,
      endLat: -6.21,
      endLng: 106.81,
    );
    final list = await trips.getForMotor(id);
    expect(list, hasLength(1));
    expect(list.first.distanceKm, 12.34);
  });

  test('recordOilChange updates lastOilChangeKm and date', () async {
    final id = await motors.create(
      name: 'M',
      brand: 'B',
      model: 'M',
      year: 2024,
      odometerInitial: 0,
      oilChangeInterval: 2000,
    );
    final date = DateTime(2025, 5, 1);
    await motors.recordOilChange(
      motorId: id,
      odometerAtChange: 2050,
      date: date,
    );
    final motor = await motors.getById(id);
    expect(motor!.lastOilChangeKm, 2050);
    expect(motor.lastOilChangeDate, date);
  });

  test('service logs are scoped to the motor', () async {
    final m1 = await motors.create(
      name: 'A',
      brand: 'B',
      model: 'M',
      year: 2024,
      odometerInitial: 0,
      oilChangeInterval: 2000,
    );
    final m2 = await motors.create(
      name: 'B',
      brand: 'B',
      model: 'M',
      year: 2024,
      odometerInitial: 0,
      oilChangeInterval: 2000,
    );
    await services.create(
      motorId: m1,
      type: 'oil_change',
      date: DateTime(2025, 4, 1),
      odometerAtService: 1500,
      shopName: 'Bengkel A',
    );
    expect(await services.getForMotor(m1), hasLength(1));
    expect(await services.getForMotor(m2), isEmpty);
  });
}
