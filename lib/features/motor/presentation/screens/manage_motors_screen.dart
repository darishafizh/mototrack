import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/providers.dart';
import '../providers/motor_providers.dart';

class ManageMotorsScreen extends ConsumerWidget {
  const ManageMotorsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final motorsAsync = ref.watch(motorsStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Kelola Motor')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/motors/add'),
        icon: const Icon(Icons.add),
        label: const Text('Tambah Motor'),
      ),
      body: motorsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (motors) {
          if (motors.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Belum ada motor. Tambahkan motor pertama Anda.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          return ListView.separated(
            itemCount: motors.length,
            separatorBuilder: (_, __) => const Divider(height: 0),
            itemBuilder: (_, i) {
              final m = motors[i];
              return ListTile(
                leading: const CircleAvatar(child: Icon(Icons.two_wheeler)),
                title: Text(m.name),
                subtitle: Text('${m.brand} ${m.model} • ${m.year}'),
                trailing: PopupMenuButton<String>(
                  onSelected: (value) async {
                    if (value == 'edit') {
                      context.push('/motors/${m.id}/edit');
                    } else if (value == 'delete') {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Hapus motor?'),
                          content: Text(
                              'Hapus ${m.name}? Riwayat trip dan service akan ikut dihapus.'),
                          actions: [
                            TextButton(
                              onPressed: () =>
                                  Navigator.of(context).pop(false),
                              child: const Text('Batal'),
                            ),
                            FilledButton.tonal(
                              onPressed: () =>
                                  Navigator.of(context).pop(true),
                              child: const Text('Hapus'),
                            ),
                          ],
                        ),
                      );
                      if (confirm == true) {
                        await ref
                            .read(motorRepositoryProvider)
                            .delete(m.id);
                      }
                    }
                  },
                  itemBuilder: (_) => const [
                    PopupMenuItem(value: 'edit', child: Text('Edit')),
                    PopupMenuItem(value: 'delete', child: Text('Hapus')),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
