import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../viewmodels/cleaning_task_viewmodel.dart';

class TaskListScreen extends ConsumerWidget {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(cleaningTaskViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Jadwal')),
      body: tasksAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Gagal memuat jadwal.'),
              ElevatedButton(
                onPressed: () {
                  ref.read(cleaningTaskViewModelProvider.notifier).loadTasks();
                },
                child: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
        data: (tasks) {
          if (tasks.isEmpty) {
            return const Center(child: Text('Belum ada jadwal kebersihan.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];

              return Card(
                child: ListTile(
                  title: Text(task.activityName),
                  subtitle: Text(
                    '${task.area}\n'
                    '${task.scheduledDate} - ${task.scheduledTime}\n'
                    'Prioritas: ${task.priority}',
                  ),
                  isThreeLine: true,
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: task.id == null
                        ? null
                        : () async {
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (dialogContext) {
                                return AlertDialog(
                                  title: const Text('Hapus Jadwal'),
                                  content: const Text(
                                    'Yakin ingin menghapus jadwal ini?',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(dialogContext, false);
                                      },
                                      child: const Text('Batal'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(dialogContext, true);
                                      },
                                      child: const Text('Hapus'),
                                    ),
                                  ],
                                );
                              },
                            );

                            if (confirm == true && context.mounted) {
                              await ref
                                  .read(cleaningTaskViewModelProvider.notifier)
                                  .deleteTask(task.id!);
                            }
                          },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
