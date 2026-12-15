import '../../resources/database_helper.dart';
import '../../models/cleaning_task.dart';
import 'cleaning_repository.dart';

class CleaningRepositoryImpl implements CleaningRepository {
  final DatabaseHelper databaseHelper;

  CleaningRepositoryImpl({
    DatabaseHelper? databaseHelper,
  }) : databaseHelper =
            databaseHelper ?? DatabaseHelper.instance;

  // READ: Mengambil semua jadwal
  @override
  Future<List<CleaningTask>> getTasks() async {
    final db = await databaseHelper.database;

    final result = await db.query(
      'cleaning_tasks',
      orderBy: 'scheduled_date ASC',
    );

    return result
        .map((map) => CleaningTask.fromMap(map))
        .toList();
  }

  // CREATE: Menambahkan jadwal
  @override
  Future<int> addTask(CleaningTask task) async {
    final db = await databaseHelper.database;

    return await db.insert(
      'cleaning_tasks',
      task.toMap()..remove('id'),
    );
  }

  // UPDATE: Mengubah jadwal
  @override
  Future<int> updateTask(CleaningTask task) async {
    final db = await databaseHelper.database;

    return await db.update(
      'cleaning_tasks',
      task.toMap()..remove('id'),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  // DELETE: Menghapus jadwal
  @override
  Future<int> deleteTask(int id) async {
    final db = await databaseHelper.database;

    return await db.delete(
      'cleaning_tasks',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}