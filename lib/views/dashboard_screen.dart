import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/cleaning_task.dart';
import 'task_form_screen.dart';
import 'task_list_screen.dart';
import '../viewmodels/cleaning_task_viewmodel.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(cleaningTaskViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('CleanRoom'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.list_alt),
            tooltip: 'Daftar Jadwal',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TaskListScreen()),
              );
            },
          ),
        ],
      ),
      body: tasksAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 48),
                const SizedBox(height: 12),
                Text('Gagal memuat jadwal: $error'),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    ref
                        .read(cleaningTaskViewModelProvider.notifier)
                        .loadTasks();
                  },
                  child: const Text('Coba Lagi'),
                ),
              ],
            ),
          ),
        ),
        data: (tasks) {
          final completed = tasks
              .where((task) => task.status == 'Selesai')
              .length;

          final pending = tasks.length - completed;

          return RefreshIndicator(
            onRefresh: () {
              return ref
                  .read(cleaningTaskViewModelProvider.notifier)
                  .loadTasks();
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Selamat Datang!',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text('Pantau jadwal kebersihan di sini.'),
                const SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child: _SummaryCard(
                        title: 'Total Jadwal',
                        count: tasks.length,
                        icon: Icons.calendar_month,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _SummaryCard(
                        title: 'Belum Selesai',
                        count: pending,
                        icon: Icons.pending_actions,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),
                const Text(
                  'Jadwal Kebersihan',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),

                if (tasks.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Icon(Icons.cleaning_services_outlined, size: 48),
                        SizedBox(height: 12),
                        Text('Belum ada jadwal kebersihan.'),
                      ],
                    ),
                  )
                else
                  ...tasks.map(
                    (task) => Card(
                      child: ListTile(
                        leading: const Icon(Icons.cleaning_services),
                        title: Text(task.activityName),
                        subtitle: Text(
                          '${task.area} • ${task.scheduledDate} • ${task.scheduledTime}',
                        ),
                        trailing: DropdownButton<String>(
                          value: task.status,
                          underline: const SizedBox(),
                          items: const [
                            DropdownMenuItem(
                              value: 'Belum selesai',
                              child: Text('Belum selesai'),
                            ),
                            DropdownMenuItem(
                              value: 'Sedang dikerjakan',
                              child: Text('Sedang dikerjakan'),
                            ),
                            DropdownMenuItem(
                              value: 'Selesai',
                              child: Text('Selesai'),
                            ),
                          ],
                          onChanged: (newStatus) async {
                            if (newStatus == null) return;

                            final updatedTask = CleaningTask(
                              id: task.id,
                              activityName: task.activityName,
                              area: task.area,
                              description: task.description,
                              scheduledDate: task.scheduledDate,
                              scheduledTime: task.scheduledTime,
                              status: newStatus,
                              priority: task.priority,
                              createdAt: task.createdAt,
                            );

                            await ref
                                .read(cleaningTaskViewModelProvider.notifier)
                                .updateTask(updatedTask);
                          },
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TaskFormScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final int count;
  final IconData icon;

  const _SummaryCard({
    required this.title,
    required this.count,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 30),
            const SizedBox(height: 8),
            Text(
              '$count',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(title, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
