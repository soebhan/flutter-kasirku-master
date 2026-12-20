import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  // 1. Membuat satu-satunya instance yang bisa dipanggil dari mana saja
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  // Constructor private agar tidak bisa dibuat instance baru dengan DatabaseHelper()
  DatabaseHelper._init();

  // 2. Getter untuk mengambil koneksi database
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('pos_mandiri.db');
    return _database!;
  }

  // 3. Membuka file database di folder penyimpanan perangkat
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  // 4. Membuat tabel saat file database pertama kali dibuat
  Future<void> _createDB(Database db, int version) async {
    // Tabel Master Produk
    await db.execute('''
      CREATE TABLE products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        price REAL NOT NULL,
        stock INTEGER NOT NULL
      )
    ''');

    // Tabel Riwayat Transaksi
    await db.execute('''
      CREATE TABLE transactions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        created_at TEXT NOT NULL,
        total_amount REAL NOT NULL,
        pay_amount REAL NOT NULL,
        change_amount REAL NOT NULL
      )
    ''');
  }
}