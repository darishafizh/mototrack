import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/providers.dart';
import '../../../../core/env.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.two_wheeler),
            title: const Text('Kelola Motor'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/motors'),
          ),
          const Divider(),
          SwitchListTile(
            secondary: const Icon(Icons.notifications_outlined),
            title: const Text('Notifikasi pengingat oli'),
            subtitle: const Text(
              'Tampilkan pengingat saat status berubah ke "Segera" atau "Ganti Sekarang".',
            ),
            value: _notificationsEnabled,
            onChanged: (v) async {
              setState(() => _notificationsEnabled = v);
              if (!v) {
                await ref.read(notificationServiceProvider).cancelAll();
              }
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Tentang API Key'),
            subtitle: Text(
              Env.hasPlacesKey
                  ? 'PLACES_API_KEY: dikonfigurasi'
                  : 'PLACES_API_KEY: belum dikonfigurasi (jalankan dengan --dart-define).',
            ),
          ),
        ],
      ),
    );
  }
}
