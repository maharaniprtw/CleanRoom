import '../../models/cleaning_task.dart';

abstract class CleaningRepository {
  // Mengambil semua jadwal kebersihan
  Future<List<CleaningTask>> getTasks();

  // Menambahkan jadwal kebersihan
  Future<int> addTask(CleaningTask task);

  // Mengubah jadwal kebersihan
  Future<int> updateTask(CleaningTask task);

  // Menghapus jadwal berdasarkan ID
  Future<int> deleteTask(int id);
}