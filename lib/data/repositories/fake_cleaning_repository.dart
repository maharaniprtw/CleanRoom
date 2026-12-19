import '../../models/cleaning_task.dart';
import 'cleaning_repository.dart';
                                                              //fakeAgar logika ViewModel dapat diuji tanpa bergantung pada database asli.
class FakeCleaningRepository implements CleaningRepository {
  final List<CleaningTask> _tasks = [
    CleaningTask(
      id: 1,
      activityName: 'Menyapu lantai',
      area: 'Kamar tidur',
      description: 'Membersihkan lantai kamar tidur',
      scheduledDate: '2026-12-15',
      scheduledTime: '08:00',
      status: 'Belum selesai',
      priority: 'Tinggi',
      createdAt: DateTime.now().toIso8601String(),
    ),
    
    CleaningTask(
      id: 2,
      activityName: 'Mengepel lantai',
      area: 'Ruang tamu',
      description: 'Mengepel lantai ruang tamu',
      scheduledDate: '2026-12-16',
      scheduledTime: '09:00',
      status: 'Selesai',
      priority: 'Sedang',
      createdAt: DateTime.now().toIso8601String(),
    ),
  ];

  @override
  Future<List<CleaningTask>> getTasks() async {
    return List.unmodifiable(_tasks);
  }

  @override
  Future<int> addTask(CleaningTask task) async {
    final newId = _tasks.isEmpty
        ? 1
        : _tasks.map((e) => e.id ?? 0).reduce(
              (a, b) => a > b ? a : b,
            ) + 1;

    final newTask = CleaningTask(
      id: newId,
      activityName: task.activityName,
      area: task.area,
      description: task.description,
      scheduledDate: task.scheduledDate,
      scheduledTime: task.scheduledTime,
      status: task.status,
      priority: task.priority,
      createdAt: task.createdAt,
    );

    _tasks.add(newTask);
    return newId;
  }

  @override
  Future<int> updateTask(CleaningTask task) async {
    final index = _tasks.indexWhere((e) => e.id == task.id);

    if (index == -1) return 0;

    _tasks[index] = task;
    return 1;
  }

  @override
  Future<int> deleteTask(int id) async {
    final oldLength = _tasks.length;

    _tasks.removeWhere((task) => task.id == id);

    return oldLength - _tasks.length;
  }
}