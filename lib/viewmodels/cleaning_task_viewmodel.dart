import 'package:flutter_riverpod/flutter_riverpod.dart';   //mwngwlola state aplikasi 

import '../models/cleaning_task.dart';                    //model jadwal kebersihan 
import '../data/repositories/cleaning_repository.dart';    //abstrack class repository 
import '../data/repositories/cleaning_repository_impl.dart';   //implementasi repository

// Menyediakan repository untuk digunakan oleh ViewModel.   //ropisotory untuk mengelola state dan menyediakan dependency seperti Repository dan ViewModel.
final cleaningRepositoryProvider = 
Provider<CleaningRepository>((ref) {
  return CleaningRepositoryImpl();                 //mmeenyiapkan sumber akses data untuk ViewModel.
});

// Menyediakan ViewModel menggunakan riverpood, state AsyncValue, datanya cleaningtask
final cleaningTaskViewModelProvider =               
    AsyncNotifierProvider<CleaningTaskViewModel,             //asyncvalue Mewakili kondisi asynchronous seperti loading, data berhasil, dan error.
    List<CleaningTask>>(          //data 
  CleaningTaskViewModel.new,
);

class CleaningTaskViewModel extends AsyncNotifier<List<CleaningTask>> {
  //variabel untuk mneyimpan repository 
  late CleaningRepository _repository;

  // Dipanggil pertama saat view model di buat 
  @override
  Future<List<CleaningTask>> build() async {     
    _repository = ref.watch(cleaningRepositoryProvider);  //mengambil repository dari provider
    return _repository.getTasks();                        //minta data jadwal dari repository
  }

  
  Future<void> loadTasks() async {          //mengambil ulang data jadwal. Saat proses berlangsung, state menjadi loading. 
    state = const AsyncLoading();            //proses, berlangsung state menjadi loading
                                             //Jika berhasil, data diperbarui. Jika gagal, state menyimpan error.
    state = await AsyncValue.guard(
      () => _repository.getTasks(),
    );
  }

  // Memeriksa input validasi sebelum jadwal ditambahkan atau diperbarui.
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

    final date = DateTime.tryParse(scheduledDate);   //DateTime digunakan untuk mengolah tanggal dan waktu. //final= variabel hanya bisa diberi nilai satu kali.
                                                    //tryParse() mencoba mengubah teks menjadi format tanggal.
    if (date == null) {
      return 'Format tanggal tidak valid.';
    }

    final today = DateTime.now();                    //Mengambil tanggal dan waktu saat ini dari perangkat.
    final selectedDate = DateTime(date.year, date.month, date.day);
    final currentDate = DateTime(today.year, today.month, today.day);

    if (selectedDate.isBefore(currentDate)) {
      return 'Tanggal pelaksanaan tidak boleh sudah lewat.';
    }

    return null;
  }

  // Menambahkan jadwal kebersihan.
  Future<void> addTask({                     //"Fungsi addTask bertanggung jawab mengatur proses penambahan jadwal, mulai dari validasi sampai memperbarui daftar data."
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
      throw ArgumentError(error);   //// Jika validasi gagal, mengembalikan ArgumentError.
    }                                     // Jika valid, membuat objek CleaningTask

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
      await _repository.addTask(task);         //setelah jadi object   ViewModel memanggil _repository.addTask(task).
      await loadTasks();
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }

  // Memperbarui jadwal kebersihan.
  Future<void> updateTask(CleaningTask task) async {     //updateTask() memperbarui jadwal berdasarkan objek CleaningTask.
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
      await loadTasks();               //memanggil loadTasks() agar daftar jadwal diperbarui. 
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }

  // Menghapus jadwal berdasarkan ID.
  Future<void> deleteTask(int id) async {         //deleteTask() menghapus jadwal berdasarkan ID.
    try {
      await _repository.deleteTask(id);
      await loadTasks();
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      rethrow;
    }
  }
}
