import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../core/database/app_database.dart';

/// Streams every motor in the database, ordered by ID (insertion order).
final motorsStreamProvider = StreamProvider<List<Motor>>((ref) {
  return ref.watch(motorRepositoryProvider).watchAll();
});

/// Currently-selected motor ID. `null` while the user has no motors yet.
final selectedMotorIdProvider = StateProvider<int?>((ref) => null);

/// Convenience provider that returns the currently-selected [Motor], or
/// `null` if the selection no longer matches any record.
final selectedMotorProvider = Provider<Motor?>((ref) {
  final motorsAsync = ref.watch(motorsStreamProvider);
  final selectedId = ref.watch(selectedMotorIdProvider);

  return motorsAsync.maybeWhen(
    data: (motors) {
      if (motors.isEmpty) return null;
      if (selectedId == null) return motors.first;
      return motors.firstWhere(
        (m) => m.id == selectedId,
        orElse: () => motors.first,
      );
    },
    orElse: () => null,
  );
});
