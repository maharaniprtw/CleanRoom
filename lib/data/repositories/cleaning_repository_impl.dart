import '../../resources/database_helper.dart';
import '../../models/cleaning_task.dart';
import 'cleaning_repository.dart';

class CleaningRepositoryImpl implements CleaningRepository {
  final DatabaseHelper databaseHelper; //repository mengambil koneksi database

  CleaningRepositoryImpl({
    DatabaseHelper? databaseHelper, 
  }) : databaseHelper = 
            databaseHelper ?? DatabaseHelper.instance;
  //Jika databaseHelper diberikan saat repository dibuat, repository memakai helper itu. 
  // Jika tidak diberikan, repository memakai DatabaseHelper.instance.
  
  // READ: Mengambil semua jadwal
  @override
  Future<List<CleaningTask>> getTasks() async { //mengambil semua jadwal dari database
    final db = await databaseHelper.database; //mengambil koneksi database dari DatabaseHelper

    final result = await db.query( //mengambil semua data dari tabel cleaning_tasks
      'cleaning_tasks', //mengambil semua data dari tabel cleaning_tasks
      orderBy: 'scheduled_date ASC', //mengurutkan hasil berdasarkan tanggal terjadwal secara ascending (dari yang paling awal ke yang paling akhir)
    );

    return result
        .map((map) => CleaningTask.fromMap(map)) //mengubah map hasil query menjadi objek CleaningTask
        .toList(); //mengubah hasil query menjadi list objek CleaningTask
  }

  // CREATE: Menambahkan jadwal
  @override
  Future<int> addTask(CleaningTask task) async { //menambahkan jadwal baru ke database
    final db = await databaseHelper.database; //mengambil koneksi database dari DatabaseHelper

    return await db.insert( //menambahkan data ke tabel cleaning_tasks
      'cleaning_tasks', //menambahkan data ke tabel cleaning_tasks
      task.toMap()..remove('id'), //mengubah objek CleaningTask menjadi map dan menghapus id karena id akan di-generate oleh database
    );
  }

  // UPDATE: Mengubah jadwal
  @override
  Future<int> updateTask(CleaningTask task) async { //mengubah jadwal yang sudah ada di database
    final db = await databaseHelper.database; //mengambil koneksi database dari DatabaseHelper

    return await db.update( //mengubah data di tabel cleaning_tasks berdasarkan id
      'cleaning_tasks',
      task.toMap()..remove('id'), //mengubah objek CleaningTask menjadi map dan menghapus id karena id tidak boleh diubah
      where: 'id = ?',
      whereArgs: [task.id], 
    );
  }

  // DELETE: Menghapus jadwal
  @override
  Future<int> deleteTask(int id) async { //menghapus jadwal dari database berdasarkan id
    final db = await databaseHelper.database; //mengambil koneksi database dari DatabaseHelper

    return await db.delete( 
      'cleaning_tasks',//menghapus data dari tabel cleaning_tasks berdasarkan id
      where: 'id = ?', 
      whereArgs: [id], 
    );
  }
}