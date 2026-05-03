import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../motor/presentation/providers/motor_providers.dart';
import '../providers/trip_providers.dart';

class ActiveTripScreen extends ConsumerStatefulWidget {
  const ActiveTripScreen({super.key});

  @override
  ConsumerState<ActiveTripScreen> createState() => _ActiveTripScreenState();
}

class _ActiveTripScreenState extends ConsumerState<ActiveTripScreen> {
  Timer? _ticker;
  Duration _elapsed = Duration.zero;
  bool _starting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _start());
  }

  Future<void> _start() async {
    setState(() => _starting = true);
    try {
      await ref.read(activeTripControllerProvider.notifier).start();
      _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
        final state = ref.read(activeTripControllerProvider);
        if (state == null) return;
        setState(() {
          _elapsed = DateTime.now().difference(state.startTime);
        });
      });
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _starting = false);
    }
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  String _fmtDuration(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.inHours)}:${two(d.inMinutes.remainder(60))}:${two(d.inSeconds.remainder(60))}';
  }

  Future<void> _stop() async {
    final motor = ref.read(selectedMotorProvider);
    if (motor == null) return;
    final result =
        await ref.read(activeTripControllerProvider.notifier).stop(motorId: motor.id);
    _ticker?.cancel();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Trip selesai. Odometer baru: ${result.newOdometer.toStringAsFixed(1)} KM',
        ),
      ),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(activeTripControllerProvider);

    return PopScope(
      canPop: state == null,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop || state == null) return;
        final cancel = await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Batalkan trip?'),
            content: const Text(
                'Trip yang sedang berjalan akan dibatalkan dan tidak disimpan.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Lanjutkan'),
              ),
              FilledButton.tonal(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Batalkan'),
              ),
            ],
          ),
        );
        if (cancel == true && context.mounted) {
          await ref.read(activeTripControllerProvider.notifier).cancel();
          if (context.mounted) context.pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Trip Aktif')),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                if (_error != null)
                  Card(
                    color: Theme.of(context).colorScheme.errorContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(_error!),
                    ),
                  ),
                if (_starting)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 32),
                    child: CircularProgressIndicator(),
                  ),
                if (state != null) ...[
                  const SizedBox(height: 32),
                  const Text('Jarak tempuh',
                      style: TextStyle(fontSize: 14)),
                  const SizedBox(height: 8),
                  Text(
                    '${state.distanceKm.toStringAsFixed(2)} KM',
                    style: const TextStyle(
                        fontSize: 64, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  const Text('Durasi',
                      style: TextStyle(fontSize: 14)),
                  const SizedBox(height: 8),
                  Text(
                    _fmtDuration(_elapsed),
                    style: const TextStyle(fontSize: 32),
                  ),
                ],
                const Spacer(),
                if (state != null)
                  FilledButton.icon(
                    onPressed: _stop,
                    icon: const Icon(Icons.stop),
                    label: const Text('Selesai'),
                    style: FilledButton.styleFrom(
                      backgroundColor:
                          Theme.of(context).colorScheme.error,
                      foregroundColor:
                          Theme.of(context).colorScheme.onError,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
