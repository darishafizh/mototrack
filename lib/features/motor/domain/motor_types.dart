/// Categorisation of motorcycles for default oil change intervals.
enum MotorType { matic, sport, trail, custom }

extension MotorTypeX on MotorType {
  String get label {
    switch (this) {
      case MotorType.matic:
        return 'Matic';
      case MotorType.sport:
        return 'Sport';
      case MotorType.trail:
        return 'Trail / Adventure';
      case MotorType.custom:
        return 'Custom';
    }
  }

  /// Default oil change interval in kilometers.
  double get defaultOilIntervalKm {
    switch (this) {
      case MotorType.matic:
        return 2000;
      case MotorType.sport:
        return 2500;
      case MotorType.trail:
        return 3000;
      case MotorType.custom:
        return 2000;
    }
  }
}
