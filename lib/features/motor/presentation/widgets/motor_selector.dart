import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../providers/motor_providers.dart';

/// Compact dropdown that lets the user switch between registered motors.
class MotorSelector extends ConsumerWidget {
  const MotorSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final motorsAsync = ref.watch(motorsStreamProvider);
    final selected = ref.watch(selectedMotorProvider);

    return motorsAsync.when(
      loading: () => const SizedBox(
        height: 24,
        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      ),
      error: (e, _) => Text('Error: $e'),
      data: (motors) {
        if (motors.isEmpty || selected == null) {
          return const SizedBox.shrink();
        }
        return DropdownButton<int>(
          value: selected.id,
          underline: const SizedBox.shrink(),
          icon: const Icon(Icons.keyboard_arrow_down),
          items: motors
              .map<DropdownMenuItem<int>>(
                (Motor m) => DropdownMenuItem<int>(
                  value: m.id,
                  child: Text(
                    '${m.name} • ${m.brand} ${m.model}',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              )
              .toList(),
          onChanged: (id) {
            if (id != null) {
              ref.read(selectedMotorIdProvider.notifier).state = id;
            }
          },
        );
      },
    );
  }
}
