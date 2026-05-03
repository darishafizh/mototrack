/// Represents the current oil change status for a motor.
enum OilStatus {
  /// Aman — more than 500 KM remaining before next change.
  aman,

  /// Segera — 500 KM or fewer remaining.
  segera,

  /// Ganti Sekarang — 0 KM or fewer remaining (overdue).
  gantiSekarang,
}

extension OilStatusX on OilStatus {
  String get label {
    switch (this) {
      case OilStatus.aman:
        return 'Aman';
      case OilStatus.segera:
        return 'Segera';
      case OilStatus.gantiSekarang:
        return 'Ganti Sekarang';
    }
  }
}

/// Pure function that computes the [OilStatus] given odometer state.
///
/// * [currentOdometerKm] — total odometer reading (KM).
/// * [lastOilChangeKm]   — odometer reading at the last oil change.
/// * [intervalKm]        — KM interval between oil changes.
///
/// Returns the [OilStatus] and the remaining KM until the next change
/// (negative when overdue).
class OilStatusResult {
  const OilStatusResult({required this.status, required this.remainingKm});

  final OilStatus status;
  final double remainingKm;
}

OilStatusResult computeOilStatus({
  required double currentOdometerKm,
  required double lastOilChangeKm,
  required double intervalKm,
}) {
  final kmSinceLastChange = currentOdometerKm - lastOilChangeKm;
  final remaining = intervalKm - kmSinceLastChange;

  final OilStatus status;
  if (remaining <= 0) {
    status = OilStatus.gantiSekarang;
  } else if (remaining <= 500) {
    status = OilStatus.segera;
  } else {
    status = OilStatus.aman;
  }

  return OilStatusResult(status: status, remainingKm: remaining);
}
