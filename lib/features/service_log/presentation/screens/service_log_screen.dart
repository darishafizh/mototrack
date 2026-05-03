import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../app/providers.dart';
import '../providers/service_log_providers.dart';

class ServiceLogScreen extends ConsumerWidget {
  const ServiceLogScreen({super.key, required this.motorId});

  final int motorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logsAsync = ref.watch(serviceLogsForMotorProvider(motorId));
    final dateFmt = DateFormat('dd MMM yyyy');

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Service')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddLogSheet(context, ref, motorId),
        icon: const Icon(Icons.add),
        label: const Text('Tambah Service'),
      ),
      body: logsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (logs) {
          if (logs.isEmpty) {
            return const Center(child: Text('Belum ada riwayat service.'));
          }
          return ListView.separated(
            itemCount: logs.length,
            separatorBuilder: (_, __) => const Divider(height: 0),
            itemBuilder: (_, i) {
              final l = logs[i];
              return ListTile(
                leading: Icon(_iconForType(l.type)),
                title: Text(_labelForType(l.type)),
                subtitle: Text(
                  '${dateFmt.format(l.date)} • ${l.odometerAtService.toStringAsFixed(0)} KM'
                  '${l.shopName != null ? '\n${l.shopName}' : ''}'
                  '${l.notes != null ? '\nCatatan: ${l.notes}' : ''}',
                ),
                isThreeLine: true,
              );
            },
          );
        },
      ),
    );
  }

  IconData _iconForType(String type) {
    switch (type) {
      case 'oil_change':
        return Icons.oil_barrel;
      case 'tune_up':
        return Icons.build;
      default:
        return Icons.handyman;
    }
  }

  String _labelForType(String type) {
    switch (type) {
      case 'oil_change':
        return 'Ganti Oli';
      case 'tune_up':
        return 'Tune Up';
      default:
        return 'Lainnya';
    }
  }
}

Future<void> _showAddLogSheet(
    BuildContext context, WidgetRef ref, int motorId) async {
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (_) => Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: _AddLogSheet(motorId: motorId),
    ),
  );
}

class _AddLogSheet extends ConsumerStatefulWidget {
  const _AddLogSheet({required this.motorId});
  final int motorId;

  @override
  ConsumerState<_AddLogSheet> createState() => _AddLogSheetState();
}

class _AddLogSheetState extends ConsumerState<_AddLogSheet> {
  final _formKey = GlobalKey<FormState>();
  final _odometer = TextEditingController();
  final _notes = TextEditingController();
  final _shop = TextEditingController();
  String _type = 'oil_change';
  DateTime _date = DateTime.now();

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final motor = await ref
          .read(motorRepositoryProvider)
          .getById(widget.motorId);
      if (motor != null && mounted) {
        _odometer.text = motor.odometerCurrent.toStringAsFixed(0);
      }
    });
  }

  @override
  void dispose() {
    _odometer.dispose();
    _notes.dispose();
    _shop.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final odometer = double.parse(_odometer.text);

    await ref.read(serviceLogRepositoryProvider).create(
          motorId: widget.motorId,
          type: _type,
          date: _date,
          odometerAtService: odometer,
          notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
          shopName: _shop.text.trim().isEmpty ? null : _shop.text.trim(),
        );

    // If this was an oil change, update the motor's lastOilChange info.
    if (_type == 'oil_change') {
      await ref.read(motorRepositoryProvider).recordOilChange(
            motorId: widget.motorId,
            odometerAtChange: odometer,
            date: _date,
          );
    }

    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Tambah Log Service',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _type,
              decoration: const InputDecoration(labelText: 'Jenis Service'),
              items: const [
                DropdownMenuItem(
                    value: 'oil_change', child: Text('Ganti Oli')),
                DropdownMenuItem(value: 'tune_up', child: Text('Tune Up')),
                DropdownMenuItem(value: 'other', child: Text('Lainnya')),
              ],
              onChanged: (v) => setState(() => _type = v ?? 'oil_change'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _odometer,
              decoration: const InputDecoration(
                labelText: 'Odometer saat service',
                suffixText: 'KM',
              ),
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              validator: (v) {
                final parsed = double.tryParse(v ?? '');
                if (parsed == null || parsed < 0) return 'Tidak valid';
                return null;
              },
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Tanggal'),
              subtitle: Text(DateFormat('dd MMM yyyy').format(_date)),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _date,
                  firstDate: DateTime(2010),
                  lastDate: DateTime.now(),
                );
                if (picked != null) setState(() => _date = picked);
              },
            ),
            TextFormField(
              controller: _shop,
              decoration: const InputDecoration(
                labelText: 'Bengkel (opsional)',
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notes,
              decoration: const InputDecoration(
                labelText: 'Catatan (opsional)',
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _submit,
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
