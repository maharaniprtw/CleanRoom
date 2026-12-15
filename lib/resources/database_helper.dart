import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  // Membuat singleton (aplikasi hanya menggunakan satu objek dari mana pun file diakses)
  static final DatabaseHelper instance = //dibuat sebagai instance tunggal:
      DatabaseHelper._init(); //konstruktor privat dan tidak dapat diakses dari luar kelas

  static Database? _database; //dibuat sebagai instance tunggal:



  DatabaseHelper._init();

  // Mengakses database
  Future<Database> get database async {
    if (_database != null) return _database!; //Jika _database sudah berisi koneksi, langsung mengembalikannya.

    _database = await _initDB('cleanroom.db'); //jika belum, _initDB dipanggil
    return _database!;
  }

  // Membuka database
  Future<Database> _initDB(String fileName) async { //membuka database dengan nama file yang diberikan
    final dbPath = await getDatabasesPath(); //mendapatkan path database default untuk platform saat ini
    final pathDB = join(dbPath, fileName); //menggabungkan path database dengan nama file untuk mendapatkan path lengkap ke database

    return await openDatabase(
      pathDB, //membuka database dengan path lengkap
      version: 2, //versi database, jika versi berubah, onUpgrade akan dipanggil
      onCreate: _createDB, //memanggil _createDB saat database dibuat untuk pertama kali
     //Ketika database baru terbentuk, sqflite memanggil _createDB(db, 2). Nilai 2 berasal dari 
     //parameter version, sedangkan db adalah koneksi yang dapat digunakan untuk membuat tabel.
    );
  }

  // Membuat tabel
  Future<void> _createDB( //membuat tabel di database
      Database db, int version) async {  //menerima objek Database dan versi database sebagai parameter
    await db.execute(''' //menjalankan perintah SQL untuk membuat tabel
      CREATE TABLE cleaning_tasks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        activity_name TEXT NOT NULL,
        area TEXT NOT NULL,
        description TEXT,
        scheduled_date TEXT,
        scheduled_time TEXT,
        status TEXT,
        priority TEXT DEFAULT 'Sedang',
        created_at TEXT
      )
    ''');
  }
}