import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/cleaning_task.dart';
import '../viewmodels/cleaning_task_viewmodel.dart';

class TaskFormScreen extends ConsumerStatefulWidget {
  final CleaningTask? task;

  const TaskFormScreen({super.key, this.task});

  @override
  ConsumerState<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends ConsumerState<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _activityController = TextEditingController();
  final _areaController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();

  String _priority = 'Sedang';
  bool _isSaving = false;

  bool get _isEditing => widget.task != null;

  @override
  void initState() {
    super.initState();

    final task = widget.task;

    if (task != null) {
      _activityController.text = task.activityName;
      _areaController.text = task.area;
      _descriptionController.text = task.description;
      _dateController.text = task.scheduledDate;
      _timeController.text = task.scheduledTime;
      _priority = task.priority;
    }
  }

  @override
  void dispose() {
    _activityController.dispose();
    _areaController.dispose();
    _descriptionController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  Future<void> _saveTask() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      if (_isEditing) {
        final oldTask = widget.task!;

        final updatedTask = CleaningTask(
          id: oldTask.id,
          activityName: _activityController.text.trim(),
          area: _areaController.text.trim(),
          description: _descriptionController.text.trim(),
          scheduledDate: _dateController.text,
          scheduledTime: _timeController.text,
          status: oldTask.status,
          priority: _priority,
          createdAt: oldTask.createdAt,
        );

        await ref
            .read(cleaningTaskViewModelProvider.notifier)
            .updateTask(updatedTask);
      } else {
        await ref
            .read(cleaningTaskViewModelProvider.notifier)
            .addTask(
              activityName: _activityController.text,
              area: _areaController.text,
              description: _descriptionController.text,
              scheduledDate: _dateController.text,
              scheduledTime: _timeController.text,
              priority: _priority,
            );
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing
                ? 'Jadwal berhasil diperbarui!'
                : 'Jadwal berhasil ditambahkan!',
          ),
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Gagal menyimpan jadwal: $e')));
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEditing ? 'Edit Jadwal' : 'Tambah Jadwal')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildField(
              controller: _activityController,
              label: 'Nama Kegiatan',
              hint: 'Contoh: Menyapu lantai',
            ),
            _buildField(
              controller: _areaController,
              label: 'Area',
              hint: 'Contoh: Ruang tamu',
            ),
            _buildField(
              controller: _descriptionController,
              label: 'Deskripsi',
              hint: 'Keterangan kegiatan (opsional)',
              requiredField: false,
            ),
            _buildField(
              controller: _dateController,
              label: 'Tanggal',
              hint: 'YYYY-MM-DD',
            ),
            _buildField(
              controller: _timeController,
              label: 'Waktu',
              hint: 'HH:MM',
            ),
            const SizedBox(height: 12),

            DropdownButtonFormField<String>(
              initialValue: _priority,
              decoration: const InputDecoration(
                labelText: 'Prioritas',
                border: OutlineInputBorder(),
              ),
              items: ['Rendah', 'Sedang', 'Tinggi']
                  .map(
                    (value) =>
                        DropdownMenuItem(value: value, child: Text(value)),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _priority = value);
                }
              },
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _isSaving ? null : _saveTask,
              child: _isSaving
                  ? const CircularProgressIndicator()
                  : Text(_isEditing ? 'Simpan Perubahan' : 'Simpan Jadwal'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    bool requiredField = true,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (requiredField && (value == null || value.trim().isEmpty)) {
            return '$label wajib diisi';
          }
          return null;
        },
      ),
    );
  }
}
