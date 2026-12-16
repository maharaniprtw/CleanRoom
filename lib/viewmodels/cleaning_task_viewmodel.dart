import 'package:flutter_riverpod/flutter_riverpod.dart';   //mwngwlola state aplikasi 

import '../models/cleaning_task.dart';                    //model jadwal kebersihan 
import '../data/repositories/cleaning_repository.dart';    //abstrack class repository 
import '../data/repositories/cleaning_repository_impl.dart';   //implementasi repository

// Menyediakan repository untuk digunakan oleh ViewModel.
final cleaningRepositoryProvider = Provider<CleaningRepository>((ref) {
  return CleaningRepositoryImpl();                     //mmeenyiapkan sumber akses data untuk ViewModel.
});

// Menyediakan ViewModel dengan state AsyncValue.
final cleaningTaskViewModelProvider =
    AsyncNotifierProvider<CleaningTaskViewModel, List<CleaningTask>>(
  CleaningTaskViewModel.new,
);

class CleaningTaskViewModel extends AsyncNotifier<List<CleaningTask>> {
  late CleaningRepository _repository;

  // Dipanggil pertama kali untuk mengambil data jadwal.
  @override
  Future<List<CleaningTask>> build() async {
    _repository = ref.watch(cleaningRepositoryProvider);
    return _repository.getTasks();
  }

  // Mengambil ulang seluruh data jadwal.
  Future<void> loadTasks() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(
      () => _repository.getTasks(),
    );
  }

  // Memeriksa input sebelum jadwal ditambahkan atau diperbarui.
  String? validateTask({
    required String activityName,
    required String area,
    required String scheduledDate,
    required String scheduledTime,
  }) {
    if (activityName.trim().isEmpty) {
      return 'Nama kegiatan wajib diisi.';
    }

    if (area.trim().isEmpty) {
      return 'Area wajib diisi.';
    }

    if (scheduledTime.trim().isEmpty) {
      return 'Waktu pelaksanaan wajib diisi.';
    }

    final date = DateTime.tryParse(scheduledDate);

    if (date == null) {
      return 'Format tanggal tidak valid.';
    }

    final today = DateTime.now();
    final selectedDate = DateTime(date.year, date.month, date.day);
    final currentDate = DateTime(today.year, today.month, today.day);

    if (selectedDate.isBefore(currentDate)) {
      return 'Tanggal pelaksanaan tidak boleh sudah lewat.';
    }

    return null;
  }

  // Menambahkan jadwal kebersihan.
  Future<void> addTask({
    required String activityName,
    required String area,
    String description = '',
    required String scheduledDate,
    required String scheduledTime,
    String status = 'Belum selesai',
    String priority = 'Sedang',
  }) async {
    final error = validateTask(
      activityName: activityName,
      area: area,
      scheduledDate: scheduledDate,
      scheduledTime: scheduledTime,
    );

    if (error != null) {
      throw ArgumentError(error);
    }

    final task = CleaningTask(
      activityName: activityName.trim(),
      area: area.trim(),
      description: description.trim(),
      scheduledDate: scheduledDate,
      scheduledTime: scheduledTime,
      status: status,
      priority: priority,
      createdAt: DateTime.now().toIso8601String(),
    );

    try {
      await _repository.addTask(task);
      await loadTasks();
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }

  // Memperbarui jadwal kebersihan.
  Future<void> updateTask(CleaningTask task) async {
    final error = validateTask(
      activityName: task.activityName,
      area: task.area,
      scheduledDate: task.scheduledDate,
      scheduledTime: task.scheduledTime,
    );

    if (error != null) {
      throw ArgumentError(error);
    }

    try {
      await _repository.updateTask(task);
      await loadTasks();
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }

  // Menghapus jadwal berdasarkan ID.
  Future<void> deleteTask(int id) async {
    try {
      await _repository.deleteTask(id);
      await loadTasks();
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }
}
