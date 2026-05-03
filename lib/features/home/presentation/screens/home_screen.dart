import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/database/app_database.dart';
import '../../../motor/presentation/providers/motor_providers.dart';
import '../../../motor/presentation/widgets/motor_selector.dart';
import '../../../service_log/domain/oil_status.dart';
import '../../../trip/presentation/providers/trip_providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final motor = ref.watch(selectedMotorProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.two_wheeler),
            SizedBox(width: 8),
            Text('MotoTrack'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      drawer: _AppDrawer(motorId: motor?.id),
      body: motor == null
          ? const _EmptyState()
          : SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Motor aktif',
                              style: TextStyle(fontSize: 12)),
                          const SizedBox(height: 4),
                          const MotorSelector(),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _OdometerCard(motor: motor),
                  const SizedBox(height: 12),
                  _OilStatusCard(motor: motor),
                  const SizedBox(height: 12),
                  _QuickStats(motorId: motor.id),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: () => context.push('/trip/active'),
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Mulai Perjalanan'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => context.push('/bengkel'),
                    icon: const Icon(Icons.location_on_outlined),
                    label: const Text('Bengkel Terdekat'),
                  ),
                ],
              ),
            ),
    );
  }
}

class _EmptyState extends ConsumerWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.two_wheeler, size: 72),
            const SizedBox(height: 12),
            const Text(
              'Belum ada motor terdaftar.',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => context.push('/motors/add'),
              icon: const Icon(Icons.add),
              label: const Text('Tambah Motor Pertama'),
            ),
          ],
        ),
      ),
    );
  }
}

class _OdometerCard extends StatelessWidget {
  const _OdometerCard({required this.motor});
  final Motor motor;

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat('#,##0.0', 'en_US');
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Odometer saat ini',
                style: TextStyle(fontSize: 12)),
            const SizedBox(height: 8),
            Text(
              '${formatter.format(motor.odometerCurrent)} KM',
              style: const TextStyle(
                  fontSize: 36, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class _OilStatusCard extends StatelessWidget {
  const _OilStatusCard({required this.motor});
  final Motor motor;

  @override
  Widget build(BuildContext context) {
    final result = computeOilStatus(
      currentOdometerKm: motor.odometerCurrent,
      lastOilChangeKm: motor.lastOilChangeKm,
      intervalKm: motor.oilChangeInterval,
    );
    final color = switch (result.status) {
      OilStatus.aman => Colors.green,
      OilStatus.segera => Colors.amber.shade800,
      OilStatus.gantiSekarang => Colors.red,
    };

    final remaining = result.remainingKm;
    final remainingText = remaining <= 0
        ? 'Terlewat ${remaining.abs().toStringAsFixed(0)} KM'
        : '${remaining.toStringAsFixed(0)} KM lagi';

    return Card(
      color: color.withValues(alpha: 0.1),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.oil_barrel, color: color, size: 36),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Status oli: ${result.status.label}',
                    style: TextStyle(
                      color: color,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(remainingText),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickStats extends ConsumerWidget {
  const _QuickStats({required this.motorId});
  final int motorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tripsAsync = ref.watch(tripsForMotorProvider(motorId));
    return tripsAsync.when(
      loading: () => const SizedBox.shrink(),
      error: (e, _) => Text('Error: $e'),
      data: (trips) {
        final now = DateTime.now();
        final monthStart = DateTime(now.year, now.month);
        final tripsThisMonth =
            trips.where((t) => t.startTime.isAfter(monthStart)).length;
        final last = trips.isNotEmpty ? trips.first : null;
        return Row(
          children: [
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Trip terakhir',
                          style: TextStyle(fontSize: 12)),
                      const SizedBox(height: 4),
                      Text(
                        last == null
                            ? '—'
                            : '${last.distanceKm.toStringAsFixed(1)} KM',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Trip bulan ini',
                          style: TextStyle(fontSize: 12)),
                      const SizedBox(height: 4),
                      Text(
                        '$tripsThisMonth',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _AppDrawer extends StatelessWidget {
  const _AppDrawer({required this.motorId});
  final int? motorId;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Text('MotoTrack',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            ),
            ListTile(
              leading: const Icon(Icons.history),
              title: const Text('Riwayat Trip'),
              enabled: motorId != null,
              onTap: () {
                Navigator.of(context).pop();
                if (motorId != null) {
                  context.push('/trip/history?motorId=$motorId');
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.build_outlined),
              title: const Text('Riwayat Service'),
              enabled: motorId != null,
              onTap: () {
                Navigator.of(context).pop();
                if (motorId != null) {
                  context.push('/service?motorId=$motorId');
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.location_on_outlined),
              title: const Text('Bengkel Terdekat'),
              onTap: () {
                Navigator.of(context).pop();
                context.push('/bengkel');
              },
            ),
            ListTile(
              leading: const Icon(Icons.two_wheeler),
              title: const Text('Kelola Motor'),
              onTap: () {
                Navigator.of(context).pop();
                context.push('/motors');
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: const Text('Pengaturan'),
              onTap: () {
                Navigator.of(context).pop();
                context.push('/settings');
              },
            ),
          ],
        ),
      ),
    );
  }
}
