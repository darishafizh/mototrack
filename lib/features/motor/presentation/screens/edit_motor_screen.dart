import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../core/database/app_database.dart';
import '../../domain/motor_types.dart';

/// Single screen used both for adding and editing a motor.
class EditMotorScreen extends ConsumerStatefulWidget {
  const EditMotorScreen({super.key, this.motor});

  final Motor? motor;

  @override
  ConsumerState<EditMotorScreen> createState() => _EditMotorScreenState();
}

class _EditMotorScreenState extends ConsumerState<EditMotorScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _name;
  late TextEditingController _brand;
  late TextEditingController _model;
  late TextEditingController _year;
  late TextEditingController _odometer;
  late TextEditingController _interval;
  MotorType _type = MotorType.matic;

  @override
  void initState() {
    super.initState();
    final m = widget.motor;
    _name = TextEditingController(text: m?.name ?? '');
    _brand = TextEditingController(text: m?.brand ?? '');
    _model = TextEditingController(text: m?.model ?? '');
    _year = TextEditingController(text: m?.year.toString() ?? '');
    _odometer = TextEditingController(
      text: (m?.odometerInitial ?? 0).toStringAsFixed(0),
    );
    _interval = TextEditingController(
      text: (m?.oilChangeInterval ?? MotorType.matic.defaultOilIntervalKm)
          .toStringAsFixed(0),
    );
  }

  @override
  void dispose() {
    _name.dispose();
    _brand.dispose();
    _model.dispose();
    _year.dispose();
    _odometer.dispose();
    _interval.dispose();
    super.dispose();
  }

  void _onTypeChanged(MotorType? type) {
    if (type == null) return;
    setState(() {
      _type = type;
      if (type != MotorType.custom) {
        _interval.text = type.defaultOilIntervalKm.toStringAsFixed(0);
      }
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final repo = ref.read(motorRepositoryProvider);
    final existing = widget.motor;
    final initialOdometer = double.parse(_odometer.text);
    final interval = double.parse(_interval.text);

    if (existing == null) {
      await repo.create(
        name: _name.text.trim(),
        brand: _brand.text.trim(),
        model: _model.text.trim(),
        year: int.parse(_year.text),
        odometerInitial: initialOdometer,
        oilChangeInterval: interval,
      );
    } else {
      await repo.update(
        existing.copyWith(
          name: _name.text.trim(),
          brand: _brand.text.trim(),
          model: _model.text.trim(),
          year: int.parse(_year.text),
          odometerInitial: initialOdometer,
          oilChangeInterval: interval,
        ),
      );
    }
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.motor != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Motor' : 'Tambah Motor'),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextFormField(
                controller: _name,
                decoration: const InputDecoration(
                  labelText: 'Nama / Panggilan',
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _brand,
                decoration: const InputDecoration(labelText: 'Merek'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _model,
                decoration: const InputDecoration(labelText: 'Model'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _year,
                decoration: const InputDecoration(labelText: 'Tahun'),
                keyboardType: TextInputType.number,
                validator: (v) {
                  final parsed = int.tryParse(v ?? '');
                  if (parsed == null || parsed < 1980 || parsed > 2100) {
                    return 'Tahun tidak valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _odometer,
                decoration: const InputDecoration(
                  labelText: 'KM Awal (Odometer)',
                  suffixText: 'KM',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (v) {
                  final parsed = double.tryParse(v ?? '');
                  if (parsed == null || parsed < 0) return 'Tidak valid';
                  return null;
                },
              ),
              const SizedBox(height: 24),
              const Text(
                'Tipe Motor',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              SegmentedButton<MotorType>(
                segments: const [
                  ButtonSegment(value: MotorType.matic, label: Text('Matic')),
                  ButtonSegment(value: MotorType.sport, label: Text('Sport')),
                  ButtonSegment(value: MotorType.trail, label: Text('Trail')),
                  ButtonSegment(
                      value: MotorType.custom, label: Text('Custom')),
                ],
                selected: {_type},
                onSelectionChanged: (s) => _onTypeChanged(s.first),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _interval,
                decoration: const InputDecoration(
                  labelText: 'Interval Ganti Oli',
                  suffixText: 'KM',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (v) {
                  final parsed = double.tryParse(v ?? '');
                  if (parsed == null || parsed <= 0) return 'Tidak valid';
                  return null;
                },
              ),
              const SizedBox(height: 32),
              FilledButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.save),
                label: Text(isEdit ? 'Simpan Perubahan' : 'Simpan Motor'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
