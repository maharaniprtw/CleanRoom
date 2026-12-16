
import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

class DatabaseHelper {
  // Membuat singleton (aplikasi hanya menggunakan satu objek dari mana pun file diakses)
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  // Mengakses database
  Future<Database> get database async {
    if (_database != null) return _database!;

    // Inisialisasi database khusus Flutter Web
    if (kIsWeb) {
      databaseFactory = databaseFactoryFfiWeb;
    }

    _database = await _initDB('cleanroom.db');
    return _database!;
  }

  // Membuka database
  Future<Database> _initDB(String fileName) async {
    // Membuka database dengan nama file yang diberikan
    final dbPath = await getDatabasesPath();
    final pathDB = join(dbPath, fileName);

    return await openDatabase(pathDB, version: 2, onCreate: _createDB);
  }

  // Membuat tabel
  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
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
