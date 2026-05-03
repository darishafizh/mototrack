// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $MotorsTable extends Motors with TableInfo<$MotorsTable, Motor> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MotorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 60),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
      'brand', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 60),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
      'model', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 60),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
      'year', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _odometerInitialMeta =
      const VerificationMeta('odometerInitial');
  @override
  late final GeneratedColumn<double> odometerInitial = GeneratedColumn<double>(
      'odometer_initial', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _odometerCurrentMeta =
      const VerificationMeta('odometerCurrent');
  @override
  late final GeneratedColumn<double> odometerCurrent = GeneratedColumn<double>(
      'odometer_current', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _oilChangeIntervalMeta =
      const VerificationMeta('oilChangeInterval');
  @override
  late final GeneratedColumn<double> oilChangeInterval =
      GeneratedColumn<double>('oil_change_interval', aliasedName, false,
          type: DriftSqlType.double,
          requiredDuringInsert: false,
          defaultValue: const Constant(2000));
  static const VerificationMeta _lastOilChangeKmMeta =
      const VerificationMeta('lastOilChangeKm');
  @override
  late final GeneratedColumn<double> lastOilChangeKm = GeneratedColumn<double>(
      'last_oil_change_km', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastOilChangeDateMeta =
      const VerificationMeta('lastOilChangeDate');
  @override
  late final GeneratedColumn<DateTime> lastOilChangeDate =
      GeneratedColumn<DateTime>('last_oil_change_date', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        brand,
        model,
        year,
        odometerInitial,
        odometerCurrent,
        oilChangeInterval,
        lastOilChangeKm,
        lastOilChangeDate,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'motors';
  @override
  VerificationContext validateIntegrity(Insertable<Motor> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('brand')) {
      context.handle(
          _brandMeta, brand.isAcceptableOrUnknown(data['brand']!, _brandMeta));
    } else if (isInserting) {
      context.missing(_brandMeta);
    }
    if (data.containsKey('model')) {
      context.handle(
          _modelMeta, model.isAcceptableOrUnknown(data['model']!, _modelMeta));
    } else if (isInserting) {
      context.missing(_modelMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
          _yearMeta, year.isAcceptableOrUnknown(data['year']!, _yearMeta));
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    if (data.containsKey('odometer_initial')) {
      context.handle(
          _odometerInitialMeta,
          odometerInitial.isAcceptableOrUnknown(
              data['odometer_initial']!, _odometerInitialMeta));
    }
    if (data.containsKey('odometer_current')) {
      context.handle(
          _odometerCurrentMeta,
          odometerCurrent.isAcceptableOrUnknown(
              data['odometer_current']!, _odometerCurrentMeta));
    }
    if (data.containsKey('oil_change_interval')) {
      context.handle(
          _oilChangeIntervalMeta,
          oilChangeInterval.isAcceptableOrUnknown(
              data['oil_change_interval']!, _oilChangeIntervalMeta));
    }
    if (data.containsKey('last_oil_change_km')) {
      context.handle(
          _lastOilChangeKmMeta,
          lastOilChangeKm.isAcceptableOrUnknown(
              data['last_oil_change_km']!, _lastOilChangeKmMeta));
    }
    if (data.containsKey('last_oil_change_date')) {
      context.handle(
          _lastOilChangeDateMeta,
          lastOilChangeDate.isAcceptableOrUnknown(
              data['last_oil_change_date']!, _lastOilChangeDateMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Motor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Motor(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      brand: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}brand'])!,
      model: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}model'])!,
      year: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}year'])!,
      odometerInitial: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}odometer_initial'])!,
      odometerCurrent: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}odometer_current'])!,
      oilChangeInterval: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}oil_change_interval'])!,
      lastOilChangeKm: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}last_oil_change_km'])!,
      lastOilChangeDate: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime,
          data['${effectivePrefix}last_oil_change_date']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $MotorsTable createAlias(String alias) {
    return $MotorsTable(attachedDatabase, alias);
  }
}

class Motor extends DataClass implements Insertable<Motor> {
  final int id;
  final String name;
  final String brand;
  final String model;
  final int year;

  /// KM when the user registered the motor.
  final double odometerInitial;

  /// Accumulated total odometer (initial + sum of trip distances).
  final double odometerCurrent;

  /// Oil change interval in KM.
  final double oilChangeInterval;

  /// Odometer reading at the last oil change.
  final double lastOilChangeKm;

  /// Date of the last oil change.
  final DateTime? lastOilChangeDate;
  final DateTime createdAt;
  const Motor(
      {required this.id,
      required this.name,
      required this.brand,
      required this.model,
      required this.year,
      required this.odometerInitial,
      required this.odometerCurrent,
      required this.oilChangeInterval,
      required this.lastOilChangeKm,
      this.lastOilChangeDate,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['brand'] = Variable<String>(brand);
    map['model'] = Variable<String>(model);
    map['year'] = Variable<int>(year);
    map['odometer_initial'] = Variable<double>(odometerInitial);
    map['odometer_current'] = Variable<double>(odometerCurrent);
    map['oil_change_interval'] = Variable<double>(oilChangeInterval);
    map['last_oil_change_km'] = Variable<double>(lastOilChangeKm);
    if (!nullToAbsent || lastOilChangeDate != null) {
      map['last_oil_change_date'] = Variable<DateTime>(lastOilChangeDate);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  MotorsCompanion toCompanion(bool nullToAbsent) {
    return MotorsCompanion(
      id: Value(id),
      name: Value(name),
      brand: Value(brand),
      model: Value(model),
      year: Value(year),
      odometerInitial: Value(odometerInitial),
      odometerCurrent: Value(odometerCurrent),
      oilChangeInterval: Value(oilChangeInterval),
      lastOilChangeKm: Value(lastOilChangeKm),
      lastOilChangeDate: lastOilChangeDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastOilChangeDate),
      createdAt: Value(createdAt),
    );
  }

  factory Motor.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Motor(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      brand: serializer.fromJson<String>(json['brand']),
      model: serializer.fromJson<String>(json['model']),
      year: serializer.fromJson<int>(json['year']),
      odometerInitial: serializer.fromJson<double>(json['odometerInitial']),
      odometerCurrent: serializer.fromJson<double>(json['odometerCurrent']),
      oilChangeInterval: serializer.fromJson<double>(json['oilChangeInterval']),
      lastOilChangeKm: serializer.fromJson<double>(json['lastOilChangeKm']),
      lastOilChangeDate:
          serializer.fromJson<DateTime?>(json['lastOilChangeDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'brand': serializer.toJson<String>(brand),
      'model': serializer.toJson<String>(model),
      'year': serializer.toJson<int>(year),
      'odometerInitial': serializer.toJson<double>(odometerInitial),
      'odometerCurrent': serializer.toJson<double>(odometerCurrent),
      'oilChangeInterval': serializer.toJson<double>(oilChangeInterval),
      'lastOilChangeKm': serializer.toJson<double>(lastOilChangeKm),
      'lastOilChangeDate': serializer.toJson<DateTime?>(lastOilChangeDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Motor copyWith(
          {int? id,
          String? name,
          String? brand,
          String? model,
          int? year,
          double? odometerInitial,
          double? odometerCurrent,
          double? oilChangeInterval,
          double? lastOilChangeKm,
          Value<DateTime?> lastOilChangeDate = const Value.absent(),
          DateTime? createdAt}) =>
      Motor(
        id: id ?? this.id,
        name: name ?? this.name,
        brand: brand ?? this.brand,
        model: model ?? this.model,
        year: year ?? this.year,
        odometerInitial: odometerInitial ?? this.odometerInitial,
        odometerCurrent: odometerCurrent ?? this.odometerCurrent,
        oilChangeInterval: oilChangeInterval ?? this.oilChangeInterval,
        lastOilChangeKm: lastOilChangeKm ?? this.lastOilChangeKm,
        lastOilChangeDate: lastOilChangeDate.present
            ? lastOilChangeDate.value
            : this.lastOilChangeDate,
        createdAt: createdAt ?? this.createdAt,
      );
  Motor copyWithCompanion(MotorsCompanion data) {
    return Motor(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      brand: data.brand.present ? data.brand.value : this.brand,
      model: data.model.present ? data.model.value : this.model,
      year: data.year.present ? data.year.value : this.year,
      odometerInitial: data.odometerInitial.present
          ? data.odometerInitial.value
          : this.odometerInitial,
      odometerCurrent: data.odometerCurrent.present
          ? data.odometerCurrent.value
          : this.odometerCurrent,
      oilChangeInterval: data.oilChangeInterval.present
          ? data.oilChangeInterval.value
          : this.oilChangeInterval,
      lastOilChangeKm: data.lastOilChangeKm.present
          ? data.lastOilChangeKm.value
          : this.lastOilChangeKm,
      lastOilChangeDate: data.lastOilChangeDate.present
          ? data.lastOilChangeDate.value
          : this.lastOilChangeDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Motor(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('year: $year, ')
          ..write('odometerInitial: $odometerInitial, ')
          ..write('odometerCurrent: $odometerCurrent, ')
          ..write('oilChangeInterval: $oilChangeInterval, ')
          ..write('lastOilChangeKm: $lastOilChangeKm, ')
          ..write('lastOilChangeDate: $lastOilChangeDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      brand,
      model,
      year,
      odometerInitial,
      odometerCurrent,
      oilChangeInterval,
      lastOilChangeKm,
      lastOilChangeDate,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Motor &&
          other.id == this.id &&
          other.name == this.name &&
          other.brand == this.brand &&
          other.model == this.model &&
          other.year == this.year &&
          other.odometerInitial == this.odometerInitial &&
          other.odometerCurrent == this.odometerCurrent &&
          other.oilChangeInterval == this.oilChangeInterval &&
          other.lastOilChangeKm == this.lastOilChangeKm &&
          other.lastOilChangeDate == this.lastOilChangeDate &&
          other.createdAt == this.createdAt);
}

class MotorsCompanion extends UpdateCompanion<Motor> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> brand;
  final Value<String> model;
  final Value<int> year;
  final Value<double> odometerInitial;
  final Value<double> odometerCurrent;
  final Value<double> oilChangeInterval;
  final Value<double> lastOilChangeKm;
  final Value<DateTime?> lastOilChangeDate;
  final Value<DateTime> createdAt;
  const MotorsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.brand = const Value.absent(),
    this.model = const Value.absent(),
    this.year = const Value.absent(),
    this.odometerInitial = const Value.absent(),
    this.odometerCurrent = const Value.absent(),
    this.oilChangeInterval = const Value.absent(),
    this.lastOilChangeKm = const Value.absent(),
    this.lastOilChangeDate = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MotorsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String brand,
    required String model,
    required int year,
    this.odometerInitial = const Value.absent(),
    this.odometerCurrent = const Value.absent(),
    this.oilChangeInterval = const Value.absent(),
    this.lastOilChangeKm = const Value.absent(),
    this.lastOilChangeDate = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : name = Value(name),
        brand = Value(brand),
        model = Value(model),
        year = Value(year);
  static Insertable<Motor> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? brand,
    Expression<String>? model,
    Expression<int>? year,
    Expression<double>? odometerInitial,
    Expression<double>? odometerCurrent,
    Expression<double>? oilChangeInterval,
    Expression<double>? lastOilChangeKm,
    Expression<DateTime>? lastOilChangeDate,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (brand != null) 'brand': brand,
      if (model != null) 'model': model,
      if (year != null) 'year': year,
      if (odometerInitial != null) 'odometer_initial': odometerInitial,
      if (odometerCurrent != null) 'odometer_current': odometerCurrent,
      if (oilChangeInterval != null) 'oil_change_interval': oilChangeInterval,
      if (lastOilChangeKm != null) 'last_oil_change_km': lastOilChangeKm,
      if (lastOilChangeDate != null) 'last_oil_change_date': lastOilChangeDate,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MotorsCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? brand,
      Value<String>? model,
      Value<int>? year,
      Value<double>? odometerInitial,
      Value<double>? odometerCurrent,
      Value<double>? oilChangeInterval,
      Value<double>? lastOilChangeKm,
      Value<DateTime?>? lastOilChangeDate,
      Value<DateTime>? createdAt}) {
    return MotorsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      year: year ?? this.year,
      odometerInitial: odometerInitial ?? this.odometerInitial,
      odometerCurrent: odometerCurrent ?? this.odometerCurrent,
      oilChangeInterval: oilChangeInterval ?? this.oilChangeInterval,
      lastOilChangeKm: lastOilChangeKm ?? this.lastOilChangeKm,
      lastOilChangeDate: lastOilChangeDate ?? this.lastOilChangeDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (odometerInitial.present) {
      map['odometer_initial'] = Variable<double>(odometerInitial.value);
    }
    if (odometerCurrent.present) {
      map['odometer_current'] = Variable<double>(odometerCurrent.value);
    }
    if (oilChangeInterval.present) {
      map['oil_change_interval'] = Variable<double>(oilChangeInterval.value);
    }
    if (lastOilChangeKm.present) {
      map['last_oil_change_km'] = Variable<double>(lastOilChangeKm.value);
    }
    if (lastOilChangeDate.present) {
      map['last_oil_change_date'] = Variable<DateTime>(lastOilChangeDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MotorsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('year: $year, ')
          ..write('odometerInitial: $odometerInitial, ')
          ..write('odometerCurrent: $odometerCurrent, ')
          ..write('oilChangeInterval: $oilChangeInterval, ')
          ..write('lastOilChangeKm: $lastOilChangeKm, ')
          ..write('lastOilChangeDate: $lastOilChangeDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $TripsTable extends Trips with TableInfo<$TripsTable, Trip> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TripsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _motorIdMeta =
      const VerificationMeta('motorId');
  @override
  late final GeneratedColumn<int> motorId = GeneratedColumn<int>(
      'motor_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES motors(id) ON DELETE CASCADE');
  static const VerificationMeta _startTimeMeta =
      const VerificationMeta('startTime');
  @override
  late final GeneratedColumn<DateTime> startTime = GeneratedColumn<DateTime>(
      'start_time', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _endTimeMeta =
      const VerificationMeta('endTime');
  @override
  late final GeneratedColumn<DateTime> endTime = GeneratedColumn<DateTime>(
      'end_time', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _distanceKmMeta =
      const VerificationMeta('distanceKm');
  @override
  late final GeneratedColumn<double> distanceKm = GeneratedColumn<double>(
      'distance_km', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _startLatMeta =
      const VerificationMeta('startLat');
  @override
  late final GeneratedColumn<double> startLat = GeneratedColumn<double>(
      'start_lat', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _startLngMeta =
      const VerificationMeta('startLng');
  @override
  late final GeneratedColumn<double> startLng = GeneratedColumn<double>(
      'start_lng', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _endLatMeta = const VerificationMeta('endLat');
  @override
  late final GeneratedColumn<double> endLat = GeneratedColumn<double>(
      'end_lat', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _endLngMeta = const VerificationMeta('endLng');
  @override
  late final GeneratedColumn<double> endLng = GeneratedColumn<double>(
      'end_lng', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        motorId,
        startTime,
        endTime,
        distanceKm,
        startLat,
        startLng,
        endLat,
        endLng
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trips';
  @override
  VerificationContext validateIntegrity(Insertable<Trip> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('motor_id')) {
      context.handle(_motorIdMeta,
          motorId.isAcceptableOrUnknown(data['motor_id']!, _motorIdMeta));
    } else if (isInserting) {
      context.missing(_motorIdMeta);
    }
    if (data.containsKey('start_time')) {
      context.handle(_startTimeMeta,
          startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta));
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(_endTimeMeta,
          endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta));
    } else if (isInserting) {
      context.missing(_endTimeMeta);
    }
    if (data.containsKey('distance_km')) {
      context.handle(
          _distanceKmMeta,
          distanceKm.isAcceptableOrUnknown(
              data['distance_km']!, _distanceKmMeta));
    } else if (isInserting) {
      context.missing(_distanceKmMeta);
    }
    if (data.containsKey('start_lat')) {
      context.handle(_startLatMeta,
          startLat.isAcceptableOrUnknown(data['start_lat']!, _startLatMeta));
    } else if (isInserting) {
      context.missing(_startLatMeta);
    }
    if (data.containsKey('start_lng')) {
      context.handle(_startLngMeta,
          startLng.isAcceptableOrUnknown(data['start_lng']!, _startLngMeta));
    } else if (isInserting) {
      context.missing(_startLngMeta);
    }
    if (data.containsKey('end_lat')) {
      context.handle(_endLatMeta,
          endLat.isAcceptableOrUnknown(data['end_lat']!, _endLatMeta));
    } else if (isInserting) {
      context.missing(_endLatMeta);
    }
    if (data.containsKey('end_lng')) {
      context.handle(_endLngMeta,
          endLng.isAcceptableOrUnknown(data['end_lng']!, _endLngMeta));
    } else if (isInserting) {
      context.missing(_endLngMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Trip map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Trip(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      motorId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}motor_id'])!,
      startTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_time'])!,
      endTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end_time'])!,
      distanceKm: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}distance_km'])!,
      startLat: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}start_lat'])!,
      startLng: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}start_lng'])!,
      endLat: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}end_lat'])!,
      endLng: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}end_lng'])!,
    );
  }

  @override
  $TripsTable createAlias(String alias) {
    return $TripsTable(attachedDatabase, alias);
  }
}

class Trip extends DataClass implements Insertable<Trip> {
  final int id;
  final int motorId;
  final DateTime startTime;
  final DateTime endTime;
  final double distanceKm;
  final double startLat;
  final double startLng;
  final double endLat;
  final double endLng;
  const Trip(
      {required this.id,
      required this.motorId,
      required this.startTime,
      required this.endTime,
      required this.distanceKm,
      required this.startLat,
      required this.startLng,
      required this.endLat,
      required this.endLng});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['motor_id'] = Variable<int>(motorId);
    map['start_time'] = Variable<DateTime>(startTime);
    map['end_time'] = Variable<DateTime>(endTime);
    map['distance_km'] = Variable<double>(distanceKm);
    map['start_lat'] = Variable<double>(startLat);
    map['start_lng'] = Variable<double>(startLng);
    map['end_lat'] = Variable<double>(endLat);
    map['end_lng'] = Variable<double>(endLng);
    return map;
  }

  TripsCompanion toCompanion(bool nullToAbsent) {
    return TripsCompanion(
      id: Value(id),
      motorId: Value(motorId),
      startTime: Value(startTime),
      endTime: Value(endTime),
      distanceKm: Value(distanceKm),
      startLat: Value(startLat),
      startLng: Value(startLng),
      endLat: Value(endLat),
      endLng: Value(endLng),
    );
  }

  factory Trip.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Trip(
      id: serializer.fromJson<int>(json['id']),
      motorId: serializer.fromJson<int>(json['motorId']),
      startTime: serializer.fromJson<DateTime>(json['startTime']),
      endTime: serializer.fromJson<DateTime>(json['endTime']),
      distanceKm: serializer.fromJson<double>(json['distanceKm']),
      startLat: serializer.fromJson<double>(json['startLat']),
      startLng: serializer.fromJson<double>(json['startLng']),
      endLat: serializer.fromJson<double>(json['endLat']),
      endLng: serializer.fromJson<double>(json['endLng']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'motorId': serializer.toJson<int>(motorId),
      'startTime': serializer.toJson<DateTime>(startTime),
      'endTime': serializer.toJson<DateTime>(endTime),
      'distanceKm': serializer.toJson<double>(distanceKm),
      'startLat': serializer.toJson<double>(startLat),
      'startLng': serializer.toJson<double>(startLng),
      'endLat': serializer.toJson<double>(endLat),
      'endLng': serializer.toJson<double>(endLng),
    };
  }

  Trip copyWith(
          {int? id,
          int? motorId,
          DateTime? startTime,
          DateTime? endTime,
          double? distanceKm,
          double? startLat,
          double? startLng,
          double? endLat,
          double? endLng}) =>
      Trip(
        id: id ?? this.id,
        motorId: motorId ?? this.motorId,
        startTime: startTime ?? this.startTime,
        endTime: endTime ?? this.endTime,
        distanceKm: distanceKm ?? this.distanceKm,
        startLat: startLat ?? this.startLat,
        startLng: startLng ?? this.startLng,
        endLat: endLat ?? this.endLat,
        endLng: endLng ?? this.endLng,
      );
  Trip copyWithCompanion(TripsCompanion data) {
    return Trip(
      id: data.id.present ? data.id.value : this.id,
      motorId: data.motorId.present ? data.motorId.value : this.motorId,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      distanceKm:
          data.distanceKm.present ? data.distanceKm.value : this.distanceKm,
      startLat: data.startLat.present ? data.startLat.value : this.startLat,
      startLng: data.startLng.present ? data.startLng.value : this.startLng,
      endLat: data.endLat.present ? data.endLat.value : this.endLat,
      endLng: data.endLng.present ? data.endLng.value : this.endLng,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Trip(')
          ..write('id: $id, ')
          ..write('motorId: $motorId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('distanceKm: $distanceKm, ')
          ..write('startLat: $startLat, ')
          ..write('startLng: $startLng, ')
          ..write('endLat: $endLat, ')
          ..write('endLng: $endLng')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, motorId, startTime, endTime, distanceKm,
      startLat, startLng, endLat, endLng);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Trip &&
          other.id == this.id &&
          other.motorId == this.motorId &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.distanceKm == this.distanceKm &&
          other.startLat == this.startLat &&
          other.startLng == this.startLng &&
          other.endLat == this.endLat &&
          other.endLng == this.endLng);
}

class TripsCompanion extends UpdateCompanion<Trip> {
  final Value<int> id;
  final Value<int> motorId;
  final Value<DateTime> startTime;
  final Value<DateTime> endTime;
  final Value<double> distanceKm;
  final Value<double> startLat;
  final Value<double> startLng;
  final Value<double> endLat;
  final Value<double> endLng;
  const TripsCompanion({
    this.id = const Value.absent(),
    this.motorId = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.distanceKm = const Value.absent(),
    this.startLat = const Value.absent(),
    this.startLng = const Value.absent(),
    this.endLat = const Value.absent(),
    this.endLng = const Value.absent(),
  });
  TripsCompanion.insert({
    this.id = const Value.absent(),
    required int motorId,
    required DateTime startTime,
    required DateTime endTime,
    required double distanceKm,
    required double startLat,
    required double startLng,
    required double endLat,
    required double endLng,
  })  : motorId = Value(motorId),
        startTime = Value(startTime),
        endTime = Value(endTime),
        distanceKm = Value(distanceKm),
        startLat = Value(startLat),
        startLng = Value(startLng),
        endLat = Value(endLat),
        endLng = Value(endLng);
  static Insertable<Trip> custom({
    Expression<int>? id,
    Expression<int>? motorId,
    Expression<DateTime>? startTime,
    Expression<DateTime>? endTime,
    Expression<double>? distanceKm,
    Expression<double>? startLat,
    Expression<double>? startLng,
    Expression<double>? endLat,
    Expression<double>? endLng,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (motorId != null) 'motor_id': motorId,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (distanceKm != null) 'distance_km': distanceKm,
      if (startLat != null) 'start_lat': startLat,
      if (startLng != null) 'start_lng': startLng,
      if (endLat != null) 'end_lat': endLat,
      if (endLng != null) 'end_lng': endLng,
    });
  }

  TripsCompanion copyWith(
      {Value<int>? id,
      Value<int>? motorId,
      Value<DateTime>? startTime,
      Value<DateTime>? endTime,
      Value<double>? distanceKm,
      Value<double>? startLat,
      Value<double>? startLng,
      Value<double>? endLat,
      Value<double>? endLng}) {
    return TripsCompanion(
      id: id ?? this.id,
      motorId: motorId ?? this.motorId,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      distanceKm: distanceKm ?? this.distanceKm,
      startLat: startLat ?? this.startLat,
      startLng: startLng ?? this.startLng,
      endLat: endLat ?? this.endLat,
      endLng: endLng ?? this.endLng,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (motorId.present) {
      map['motor_id'] = Variable<int>(motorId.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<DateTime>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<DateTime>(endTime.value);
    }
    if (distanceKm.present) {
      map['distance_km'] = Variable<double>(distanceKm.value);
    }
    if (startLat.present) {
      map['start_lat'] = Variable<double>(startLat.value);
    }
    if (startLng.present) {
      map['start_lng'] = Variable<double>(startLng.value);
    }
    if (endLat.present) {
      map['end_lat'] = Variable<double>(endLat.value);
    }
    if (endLng.present) {
      map['end_lng'] = Variable<double>(endLng.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TripsCompanion(')
          ..write('id: $id, ')
          ..write('motorId: $motorId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('distanceKm: $distanceKm, ')
          ..write('startLat: $startLat, ')
          ..write('startLng: $startLng, ')
          ..write('endLat: $endLat, ')
          ..write('endLng: $endLng')
          ..write(')'))
        .toString();
  }
}

class $ServiceLogsTable extends ServiceLogs
    with TableInfo<$ServiceLogsTable, ServiceLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServiceLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _motorIdMeta =
      const VerificationMeta('motorId');
  @override
  late final GeneratedColumn<int> motorId = GeneratedColumn<int>(
      'motor_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES motors(id) ON DELETE CASCADE');
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 30),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _odometerAtServiceMeta =
      const VerificationMeta('odometerAtService');
  @override
  late final GeneratedColumn<double> odometerAtService =
      GeneratedColumn<double>('odometer_at_service', aliasedName, false,
          type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _shopNameMeta =
      const VerificationMeta('shopName');
  @override
  late final GeneratedColumn<String> shopName = GeneratedColumn<String>(
      'shop_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, motorId, type, date, odometerAtService, notes, shopName];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'service_logs';
  @override
  VerificationContext validateIntegrity(Insertable<ServiceLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('motor_id')) {
      context.handle(_motorIdMeta,
          motorId.isAcceptableOrUnknown(data['motor_id']!, _motorIdMeta));
    } else if (isInserting) {
      context.missing(_motorIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('odometer_at_service')) {
      context.handle(
          _odometerAtServiceMeta,
          odometerAtService.isAcceptableOrUnknown(
              data['odometer_at_service']!, _odometerAtServiceMeta));
    } else if (isInserting) {
      context.missing(_odometerAtServiceMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('shop_name')) {
      context.handle(_shopNameMeta,
          shopName.isAcceptableOrUnknown(data['shop_name']!, _shopNameMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServiceLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServiceLog(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      motorId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}motor_id'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      odometerAtService: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}odometer_at_service'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      shopName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}shop_name']),
    );
  }

  @override
  $ServiceLogsTable createAlias(String alias) {
    return $ServiceLogsTable(attachedDatabase, alias);
  }
}

class ServiceLog extends DataClass implements Insertable<ServiceLog> {
  final int id;
  final int motorId;

  /// "oil_change", "tune_up", "other".
  final String type;
  final DateTime date;
  final double odometerAtService;
  final String? notes;
  final String? shopName;
  const ServiceLog(
      {required this.id,
      required this.motorId,
      required this.type,
      required this.date,
      required this.odometerAtService,
      this.notes,
      this.shopName});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['motor_id'] = Variable<int>(motorId);
    map['type'] = Variable<String>(type);
    map['date'] = Variable<DateTime>(date);
    map['odometer_at_service'] = Variable<double>(odometerAtService);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || shopName != null) {
      map['shop_name'] = Variable<String>(shopName);
    }
    return map;
  }

  ServiceLogsCompanion toCompanion(bool nullToAbsent) {
    return ServiceLogsCompanion(
      id: Value(id),
      motorId: Value(motorId),
      type: Value(type),
      date: Value(date),
      odometerAtService: Value(odometerAtService),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      shopName: shopName == null && nullToAbsent
          ? const Value.absent()
          : Value(shopName),
    );
  }

  factory ServiceLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServiceLog(
      id: serializer.fromJson<int>(json['id']),
      motorId: serializer.fromJson<int>(json['motorId']),
      type: serializer.fromJson<String>(json['type']),
      date: serializer.fromJson<DateTime>(json['date']),
      odometerAtService: serializer.fromJson<double>(json['odometerAtService']),
      notes: serializer.fromJson<String?>(json['notes']),
      shopName: serializer.fromJson<String?>(json['shopName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'motorId': serializer.toJson<int>(motorId),
      'type': serializer.toJson<String>(type),
      'date': serializer.toJson<DateTime>(date),
      'odometerAtService': serializer.toJson<double>(odometerAtService),
      'notes': serializer.toJson<String?>(notes),
      'shopName': serializer.toJson<String?>(shopName),
    };
  }

  ServiceLog copyWith(
          {int? id,
          int? motorId,
          String? type,
          DateTime? date,
          double? odometerAtService,
          Value<String?> notes = const Value.absent(),
          Value<String?> shopName = const Value.absent()}) =>
      ServiceLog(
        id: id ?? this.id,
        motorId: motorId ?? this.motorId,
        type: type ?? this.type,
        date: date ?? this.date,
        odometerAtService: odometerAtService ?? this.odometerAtService,
        notes: notes.present ? notes.value : this.notes,
        shopName: shopName.present ? shopName.value : this.shopName,
      );
  ServiceLog copyWithCompanion(ServiceLogsCompanion data) {
    return ServiceLog(
      id: data.id.present ? data.id.value : this.id,
      motorId: data.motorId.present ? data.motorId.value : this.motorId,
      type: data.type.present ? data.type.value : this.type,
      date: data.date.present ? data.date.value : this.date,
      odometerAtService: data.odometerAtService.present
          ? data.odometerAtService.value
          : this.odometerAtService,
      notes: data.notes.present ? data.notes.value : this.notes,
      shopName: data.shopName.present ? data.shopName.value : this.shopName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServiceLog(')
          ..write('id: $id, ')
          ..write('motorId: $motorId, ')
          ..write('type: $type, ')
          ..write('date: $date, ')
          ..write('odometerAtService: $odometerAtService, ')
          ..write('notes: $notes, ')
          ..write('shopName: $shopName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, motorId, type, date, odometerAtService, notes, shopName);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServiceLog &&
          other.id == this.id &&
          other.motorId == this.motorId &&
          other.type == this.type &&
          other.date == this.date &&
          other.odometerAtService == this.odometerAtService &&
          other.notes == this.notes &&
          other.shopName == this.shopName);
}

class ServiceLogsCompanion extends UpdateCompanion<ServiceLog> {
  final Value<int> id;
  final Value<int> motorId;
  final Value<String> type;
  final Value<DateTime> date;
  final Value<double> odometerAtService;
  final Value<String?> notes;
  final Value<String?> shopName;
  const ServiceLogsCompanion({
    this.id = const Value.absent(),
    this.motorId = const Value.absent(),
    this.type = const Value.absent(),
    this.date = const Value.absent(),
    this.odometerAtService = const Value.absent(),
    this.notes = const Value.absent(),
    this.shopName = const Value.absent(),
  });
  ServiceLogsCompanion.insert({
    this.id = const Value.absent(),
    required int motorId,
    required String type,
    required DateTime date,
    required double odometerAtService,
    this.notes = const Value.absent(),
    this.shopName = const Value.absent(),
  })  : motorId = Value(motorId),
        type = Value(type),
        date = Value(date),
        odometerAtService = Value(odometerAtService);
  static Insertable<ServiceLog> custom({
    Expression<int>? id,
    Expression<int>? motorId,
    Expression<String>? type,
    Expression<DateTime>? date,
    Expression<double>? odometerAtService,
    Expression<String>? notes,
    Expression<String>? shopName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (motorId != null) 'motor_id': motorId,
      if (type != null) 'type': type,
      if (date != null) 'date': date,
      if (odometerAtService != null) 'odometer_at_service': odometerAtService,
      if (notes != null) 'notes': notes,
      if (shopName != null) 'shop_name': shopName,
    });
  }

  ServiceLogsCompanion copyWith(
      {Value<int>? id,
      Value<int>? motorId,
      Value<String>? type,
      Value<DateTime>? date,
      Value<double>? odometerAtService,
      Value<String?>? notes,
      Value<String?>? shopName}) {
    return ServiceLogsCompanion(
      id: id ?? this.id,
      motorId: motorId ?? this.motorId,
      type: type ?? this.type,
      date: date ?? this.date,
      odometerAtService: odometerAtService ?? this.odometerAtService,
      notes: notes ?? this.notes,
      shopName: shopName ?? this.shopName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (motorId.present) {
      map['motor_id'] = Variable<int>(motorId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (odometerAtService.present) {
      map['odometer_at_service'] = Variable<double>(odometerAtService.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (shopName.present) {
      map['shop_name'] = Variable<String>(shopName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServiceLogsCompanion(')
          ..write('id: $id, ')
          ..write('motorId: $motorId, ')
          ..write('type: $type, ')
          ..write('date: $date, ')
          ..write('odometerAtService: $odometerAtService, ')
          ..write('notes: $notes, ')
          ..write('shopName: $shopName')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MotorsTable motors = $MotorsTable(this);
  late final $TripsTable trips = $TripsTable(this);
  late final $ServiceLogsTable serviceLogs = $ServiceLogsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [motors, trips, serviceLogs];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('motors',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('trips', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('motors',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('service_logs', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$MotorsTableCreateCompanionBuilder = MotorsCompanion Function({
  Value<int> id,
  required String name,
  required String brand,
  required String model,
  required int year,
  Value<double> odometerInitial,
  Value<double> odometerCurrent,
  Value<double> oilChangeInterval,
  Value<double> lastOilChangeKm,
  Value<DateTime?> lastOilChangeDate,
  Value<DateTime> createdAt,
});
typedef $$MotorsTableUpdateCompanionBuilder = MotorsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> brand,
  Value<String> model,
  Value<int> year,
  Value<double> odometerInitial,
  Value<double> odometerCurrent,
  Value<double> oilChangeInterval,
  Value<double> lastOilChangeKm,
  Value<DateTime?> lastOilChangeDate,
  Value<DateTime> createdAt,
});

final class $$MotorsTableReferences
    extends BaseReferences<_$AppDatabase, $MotorsTable, Motor> {
  $$MotorsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TripsTable, List<Trip>> _tripsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.trips,
          aliasName: $_aliasNameGenerator(db.motors.id, db.trips.motorId));

  $$TripsTableProcessedTableManager get tripsRefs {
    final manager = $$TripsTableTableManager($_db, $_db.trips)
        .filter((f) => f.motorId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_tripsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ServiceLogsTable, List<ServiceLog>>
      _serviceLogsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.serviceLogs,
              aliasName:
                  $_aliasNameGenerator(db.motors.id, db.serviceLogs.motorId));

  $$ServiceLogsTableProcessedTableManager get serviceLogsRefs {
    final manager = $$ServiceLogsTableTableManager($_db, $_db.serviceLogs)
        .filter((f) => f.motorId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_serviceLogsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$MotorsTableFilterComposer
    extends Composer<_$AppDatabase, $MotorsTable> {
  $$MotorsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get brand => $composableBuilder(
      column: $table.brand, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get model => $composableBuilder(
      column: $table.model, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get year => $composableBuilder(
      column: $table.year, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get odometerInitial => $composableBuilder(
      column: $table.odometerInitial,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get odometerCurrent => $composableBuilder(
      column: $table.odometerCurrent,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get oilChangeInterval => $composableBuilder(
      column: $table.oilChangeInterval,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get lastOilChangeKm => $composableBuilder(
      column: $table.lastOilChangeKm,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastOilChangeDate => $composableBuilder(
      column: $table.lastOilChangeDate,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> tripsRefs(
      Expression<bool> Function($$TripsTableFilterComposer f) f) {
    final $$TripsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.trips,
        getReferencedColumn: (t) => t.motorId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TripsTableFilterComposer(
              $db: $db,
              $table: $db.trips,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> serviceLogsRefs(
      Expression<bool> Function($$ServiceLogsTableFilterComposer f) f) {
    final $$ServiceLogsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.serviceLogs,
        getReferencedColumn: (t) => t.motorId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ServiceLogsTableFilterComposer(
              $db: $db,
              $table: $db.serviceLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MotorsTableOrderingComposer
    extends Composer<_$AppDatabase, $MotorsTable> {
  $$MotorsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get brand => $composableBuilder(
      column: $table.brand, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get model => $composableBuilder(
      column: $table.model, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get year => $composableBuilder(
      column: $table.year, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get odometerInitial => $composableBuilder(
      column: $table.odometerInitial,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get odometerCurrent => $composableBuilder(
      column: $table.odometerCurrent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get oilChangeInterval => $composableBuilder(
      column: $table.oilChangeInterval,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get lastOilChangeKm => $composableBuilder(
      column: $table.lastOilChangeKm,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastOilChangeDate => $composableBuilder(
      column: $table.lastOilChangeDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$MotorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MotorsTable> {
  $$MotorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<double> get odometerInitial => $composableBuilder(
      column: $table.odometerInitial, builder: (column) => column);

  GeneratedColumn<double> get odometerCurrent => $composableBuilder(
      column: $table.odometerCurrent, builder: (column) => column);

  GeneratedColumn<double> get oilChangeInterval => $composableBuilder(
      column: $table.oilChangeInterval, builder: (column) => column);

  GeneratedColumn<double> get lastOilChangeKm => $composableBuilder(
      column: $table.lastOilChangeKm, builder: (column) => column);

  GeneratedColumn<DateTime> get lastOilChangeDate => $composableBuilder(
      column: $table.lastOilChangeDate, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> tripsRefs<T extends Object>(
      Expression<T> Function($$TripsTableAnnotationComposer a) f) {
    final $$TripsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.trips,
        getReferencedColumn: (t) => t.motorId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TripsTableAnnotationComposer(
              $db: $db,
              $table: $db.trips,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> serviceLogsRefs<T extends Object>(
      Expression<T> Function($$ServiceLogsTableAnnotationComposer a) f) {
    final $$ServiceLogsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.serviceLogs,
        getReferencedColumn: (t) => t.motorId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ServiceLogsTableAnnotationComposer(
              $db: $db,
              $table: $db.serviceLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$MotorsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MotorsTable,
    Motor,
    $$MotorsTableFilterComposer,
    $$MotorsTableOrderingComposer,
    $$MotorsTableAnnotationComposer,
    $$MotorsTableCreateCompanionBuilder,
    $$MotorsTableUpdateCompanionBuilder,
    (Motor, $$MotorsTableReferences),
    Motor,
    PrefetchHooks Function({bool tripsRefs, bool serviceLogsRefs})> {
  $$MotorsTableTableManager(_$AppDatabase db, $MotorsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MotorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MotorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MotorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> brand = const Value.absent(),
            Value<String> model = const Value.absent(),
            Value<int> year = const Value.absent(),
            Value<double> odometerInitial = const Value.absent(),
            Value<double> odometerCurrent = const Value.absent(),
            Value<double> oilChangeInterval = const Value.absent(),
            Value<double> lastOilChangeKm = const Value.absent(),
            Value<DateTime?> lastOilChangeDate = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              MotorsCompanion(
            id: id,
            name: name,
            brand: brand,
            model: model,
            year: year,
            odometerInitial: odometerInitial,
            odometerCurrent: odometerCurrent,
            oilChangeInterval: oilChangeInterval,
            lastOilChangeKm: lastOilChangeKm,
            lastOilChangeDate: lastOilChangeDate,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String brand,
            required String model,
            required int year,
            Value<double> odometerInitial = const Value.absent(),
            Value<double> odometerCurrent = const Value.absent(),
            Value<double> oilChangeInterval = const Value.absent(),
            Value<double> lastOilChangeKm = const Value.absent(),
            Value<DateTime?> lastOilChangeDate = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              MotorsCompanion.insert(
            id: id,
            name: name,
            brand: brand,
            model: model,
            year: year,
            odometerInitial: odometerInitial,
            odometerCurrent: odometerCurrent,
            oilChangeInterval: oilChangeInterval,
            lastOilChangeKm: lastOilChangeKm,
            lastOilChangeDate: lastOilChangeDate,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$MotorsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {tripsRefs = false, serviceLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (tripsRefs) db.trips,
                if (serviceLogsRefs) db.serviceLogs
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (tripsRefs)
                    await $_getPrefetchedData<Motor, $MotorsTable, Trip>(
                        currentTable: table,
                        referencedTable:
                            $$MotorsTableReferences._tripsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MotorsTableReferences(db, table, p0).tripsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.motorId == item.id),
                        typedResults: items),
                  if (serviceLogsRefs)
                    await $_getPrefetchedData<Motor, $MotorsTable, ServiceLog>(
                        currentTable: table,
                        referencedTable:
                            $$MotorsTableReferences._serviceLogsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$MotorsTableReferences(db, table, p0)
                                .serviceLogsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.motorId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$MotorsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MotorsTable,
    Motor,
    $$MotorsTableFilterComposer,
    $$MotorsTableOrderingComposer,
    $$MotorsTableAnnotationComposer,
    $$MotorsTableCreateCompanionBuilder,
    $$MotorsTableUpdateCompanionBuilder,
    (Motor, $$MotorsTableReferences),
    Motor,
    PrefetchHooks Function({bool tripsRefs, bool serviceLogsRefs})>;
typedef $$TripsTableCreateCompanionBuilder = TripsCompanion Function({
  Value<int> id,
  required int motorId,
  required DateTime startTime,
  required DateTime endTime,
  required double distanceKm,
  required double startLat,
  required double startLng,
  required double endLat,
  required double endLng,
});
typedef $$TripsTableUpdateCompanionBuilder = TripsCompanion Function({
  Value<int> id,
  Value<int> motorId,
  Value<DateTime> startTime,
  Value<DateTime> endTime,
  Value<double> distanceKm,
  Value<double> startLat,
  Value<double> startLng,
  Value<double> endLat,
  Value<double> endLng,
});

final class $$TripsTableReferences
    extends BaseReferences<_$AppDatabase, $TripsTable, Trip> {
  $$TripsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MotorsTable _motorIdTable(_$AppDatabase db) => db.motors
      .createAlias($_aliasNameGenerator(db.trips.motorId, db.motors.id));

  $$MotorsTableProcessedTableManager get motorId {
    final $_column = $_itemColumn<int>('motor_id')!;

    final manager = $$MotorsTableTableManager($_db, $_db.motors)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_motorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$TripsTableFilterComposer extends Composer<_$AppDatabase, $TripsTable> {
  $$TripsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startTime => $composableBuilder(
      column: $table.startTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endTime => $composableBuilder(
      column: $table.endTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get distanceKm => $composableBuilder(
      column: $table.distanceKm, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get startLat => $composableBuilder(
      column: $table.startLat, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get startLng => $composableBuilder(
      column: $table.startLng, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get endLat => $composableBuilder(
      column: $table.endLat, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get endLng => $composableBuilder(
      column: $table.endLng, builder: (column) => ColumnFilters(column));

  $$MotorsTableFilterComposer get motorId {
    final $$MotorsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.motorId,
        referencedTable: $db.motors,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MotorsTableFilterComposer(
              $db: $db,
              $table: $db.motors,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TripsTableOrderingComposer
    extends Composer<_$AppDatabase, $TripsTable> {
  $$TripsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startTime => $composableBuilder(
      column: $table.startTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endTime => $composableBuilder(
      column: $table.endTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get distanceKm => $composableBuilder(
      column: $table.distanceKm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get startLat => $composableBuilder(
      column: $table.startLat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get startLng => $composableBuilder(
      column: $table.startLng, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get endLat => $composableBuilder(
      column: $table.endLat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get endLng => $composableBuilder(
      column: $table.endLng, builder: (column) => ColumnOrderings(column));

  $$MotorsTableOrderingComposer get motorId {
    final $$MotorsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.motorId,
        referencedTable: $db.motors,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MotorsTableOrderingComposer(
              $db: $db,
              $table: $db.motors,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TripsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TripsTable> {
  $$TripsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<DateTime> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<double> get distanceKm => $composableBuilder(
      column: $table.distanceKm, builder: (column) => column);

  GeneratedColumn<double> get startLat =>
      $composableBuilder(column: $table.startLat, builder: (column) => column);

  GeneratedColumn<double> get startLng =>
      $composableBuilder(column: $table.startLng, builder: (column) => column);

  GeneratedColumn<double> get endLat =>
      $composableBuilder(column: $table.endLat, builder: (column) => column);

  GeneratedColumn<double> get endLng =>
      $composableBuilder(column: $table.endLng, builder: (column) => column);

  $$MotorsTableAnnotationComposer get motorId {
    final $$MotorsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.motorId,
        referencedTable: $db.motors,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MotorsTableAnnotationComposer(
              $db: $db,
              $table: $db.motors,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TripsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TripsTable,
    Trip,
    $$TripsTableFilterComposer,
    $$TripsTableOrderingComposer,
    $$TripsTableAnnotationComposer,
    $$TripsTableCreateCompanionBuilder,
    $$TripsTableUpdateCompanionBuilder,
    (Trip, $$TripsTableReferences),
    Trip,
    PrefetchHooks Function({bool motorId})> {
  $$TripsTableTableManager(_$AppDatabase db, $TripsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TripsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TripsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TripsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> motorId = const Value.absent(),
            Value<DateTime> startTime = const Value.absent(),
            Value<DateTime> endTime = const Value.absent(),
            Value<double> distanceKm = const Value.absent(),
            Value<double> startLat = const Value.absent(),
            Value<double> startLng = const Value.absent(),
            Value<double> endLat = const Value.absent(),
            Value<double> endLng = const Value.absent(),
          }) =>
              TripsCompanion(
            id: id,
            motorId: motorId,
            startTime: startTime,
            endTime: endTime,
            distanceKm: distanceKm,
            startLat: startLat,
            startLng: startLng,
            endLat: endLat,
            endLng: endLng,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int motorId,
            required DateTime startTime,
            required DateTime endTime,
            required double distanceKm,
            required double startLat,
            required double startLng,
            required double endLat,
            required double endLng,
          }) =>
              TripsCompanion.insert(
            id: id,
            motorId: motorId,
            startTime: startTime,
            endTime: endTime,
            distanceKm: distanceKm,
            startLat: startLat,
            startLng: startLng,
            endLat: endLat,
            endLng: endLng,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$TripsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({motorId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (motorId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.motorId,
                    referencedTable: $$TripsTableReferences._motorIdTable(db),
                    referencedColumn:
                        $$TripsTableReferences._motorIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$TripsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TripsTable,
    Trip,
    $$TripsTableFilterComposer,
    $$TripsTableOrderingComposer,
    $$TripsTableAnnotationComposer,
    $$TripsTableCreateCompanionBuilder,
    $$TripsTableUpdateCompanionBuilder,
    (Trip, $$TripsTableReferences),
    Trip,
    PrefetchHooks Function({bool motorId})>;
typedef $$ServiceLogsTableCreateCompanionBuilder = ServiceLogsCompanion
    Function({
  Value<int> id,
  required int motorId,
  required String type,
  required DateTime date,
  required double odometerAtService,
  Value<String?> notes,
  Value<String?> shopName,
});
typedef $$ServiceLogsTableUpdateCompanionBuilder = ServiceLogsCompanion
    Function({
  Value<int> id,
  Value<int> motorId,
  Value<String> type,
  Value<DateTime> date,
  Value<double> odometerAtService,
  Value<String?> notes,
  Value<String?> shopName,
});

final class $$ServiceLogsTableReferences
    extends BaseReferences<_$AppDatabase, $ServiceLogsTable, ServiceLog> {
  $$ServiceLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MotorsTable _motorIdTable(_$AppDatabase db) => db.motors
      .createAlias($_aliasNameGenerator(db.serviceLogs.motorId, db.motors.id));

  $$MotorsTableProcessedTableManager get motorId {
    final $_column = $_itemColumn<int>('motor_id')!;

    final manager = $$MotorsTableTableManager($_db, $_db.motors)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_motorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ServiceLogsTableFilterComposer
    extends Composer<_$AppDatabase, $ServiceLogsTable> {
  $$ServiceLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get odometerAtService => $composableBuilder(
      column: $table.odometerAtService,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get shopName => $composableBuilder(
      column: $table.shopName, builder: (column) => ColumnFilters(column));

  $$MotorsTableFilterComposer get motorId {
    final $$MotorsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.motorId,
        referencedTable: $db.motors,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MotorsTableFilterComposer(
              $db: $db,
              $table: $db.motors,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ServiceLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $ServiceLogsTable> {
  $$ServiceLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get odometerAtService => $composableBuilder(
      column: $table.odometerAtService,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get shopName => $composableBuilder(
      column: $table.shopName, builder: (column) => ColumnOrderings(column));

  $$MotorsTableOrderingComposer get motorId {
    final $$MotorsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.motorId,
        referencedTable: $db.motors,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MotorsTableOrderingComposer(
              $db: $db,
              $table: $db.motors,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ServiceLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServiceLogsTable> {
  $$ServiceLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<double> get odometerAtService => $composableBuilder(
      column: $table.odometerAtService, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get shopName =>
      $composableBuilder(column: $table.shopName, builder: (column) => column);

  $$MotorsTableAnnotationComposer get motorId {
    final $$MotorsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.motorId,
        referencedTable: $db.motors,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MotorsTableAnnotationComposer(
              $db: $db,
              $table: $db.motors,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ServiceLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ServiceLogsTable,
    ServiceLog,
    $$ServiceLogsTableFilterComposer,
    $$ServiceLogsTableOrderingComposer,
    $$ServiceLogsTableAnnotationComposer,
    $$ServiceLogsTableCreateCompanionBuilder,
    $$ServiceLogsTableUpdateCompanionBuilder,
    (ServiceLog, $$ServiceLogsTableReferences),
    ServiceLog,
    PrefetchHooks Function({bool motorId})> {
  $$ServiceLogsTableTableManager(_$AppDatabase db, $ServiceLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServiceLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ServiceLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ServiceLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> motorId = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<double> odometerAtService = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> shopName = const Value.absent(),
          }) =>
              ServiceLogsCompanion(
            id: id,
            motorId: motorId,
            type: type,
            date: date,
            odometerAtService: odometerAtService,
            notes: notes,
            shopName: shopName,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int motorId,
            required String type,
            required DateTime date,
            required double odometerAtService,
            Value<String?> notes = const Value.absent(),
            Value<String?> shopName = const Value.absent(),
          }) =>
              ServiceLogsCompanion.insert(
            id: id,
            motorId: motorId,
            type: type,
            date: date,
            odometerAtService: odometerAtService,
            notes: notes,
            shopName: shopName,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ServiceLogsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({motorId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (motorId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.motorId,
                    referencedTable:
                        $$ServiceLogsTableReferences._motorIdTable(db),
                    referencedColumn:
                        $$ServiceLogsTableReferences._motorIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ServiceLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ServiceLogsTable,
    ServiceLog,
    $$ServiceLogsTableFilterComposer,
    $$ServiceLogsTableOrderingComposer,
    $$ServiceLogsTableAnnotationComposer,
    $$ServiceLogsTableCreateCompanionBuilder,
    $$ServiceLogsTableUpdateCompanionBuilder,
    (ServiceLog, $$ServiceLogsTableReferences),
    ServiceLog,
    PrefetchHooks Function({bool motorId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MotorsTableTableManager get motors =>
      $$MotorsTableTableManager(_db, _db.motors);
  $$TripsTableTableManager get trips =>
      $$TripsTableTableManager(_db, _db.trips);
  $$ServiceLogsTableTableManager get serviceLogs =>
      $$ServiceLogsTableTableManager(_db, _db.serviceLogs);
}
