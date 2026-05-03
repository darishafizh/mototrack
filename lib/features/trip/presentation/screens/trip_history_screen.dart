import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../providers/trip_providers.dart';

class TripHistoryScreen extends ConsumerWidget {
  const TripHistoryScreen({super.key, required this.motorId});

  final int motorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tripsAsync = ref.watch(tripsForMotorProvider(motorId));
    final dateFmt = DateFormat('dd MMM yyyy, HH:mm');

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Trip')),
      body: tripsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (trips) {
          if (trips.isEmpty) {
            return const Center(child: Text('Belum ada trip tercatat.'));
          }
          return ListView.separated(
            itemCount: trips.length,
            separatorBuilder: (_, __) => const Divider(height: 0),
            itemBuilder: (_, i) {
              final t = trips[i];
              final duration = t.endTime.difference(t.startTime);
              return ListTile(
                leading: const Icon(Icons.directions),
                title: Text('${t.distanceKm.toStringAsFixed(2)} KM'),
                subtitle: Text(
                  '${dateFmt.format(t.startTime)}\n'
                  'Durasi: ${duration.inMinutes} menit',
                ),
                isThreeLine: true,
              );
            },
          );
        },
      ),
    );
  }
}
