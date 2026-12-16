import 'package:material_ui/material_ui.dart';

import '../models/cleaning_task.dart';
import 'task_form_screen.dart';

class TaskDetailScreen extends StatelessWidget {
  final CleaningTask task;

  const TaskDetailScreen({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Jadwal'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(
                Icons.cleaning_services,
                size: 80,
                color: Color(0xFF2E8B72),
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              'Informasi Kegiatan',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            _detailItem('Nama Kegiatan', task.activityName),
            _detailItem('Area', task.area),
            _detailItem('Deskripsi', task.description),
            _detailItem('Tanggal Pelaksanaan', task.scheduledDate),
            _detailItem('Waktu Pelaksanaan', task.scheduledTime),
            _detailItem('Status', task.status),
            _detailItem('Prioritas', task.priority),
            _detailItem('Tanggal Dibuat', task.createdAt),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.edit),
                label: const Text('Edit Jadwal'),
                onPressed: () async {
                  final updated = await Navigator.push<bool>(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TaskFormScreen(task: task),
                    ),
                  );

                  if (updated == true && context.mounted) {
                    Navigator.pop(context);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailItem(String title, String value) {
    return Card(
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value.isEmpty ? '-' : value),
      ),
    );
  }
}
