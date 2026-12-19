import 'package:path/path.dart' as p;
import 'package:pengingat_odalan_pura/models/pura.dart';
import 'package:sqflite/sqflite.dart';

/// Singleton pengelola database lokal SQLite (`odalan_pura.db`).
class PuraDatabase {
  PuraDatabase._internal();

  static final PuraDatabase instance = PuraDatabase._internal();

  static const String _databaseName = 'odalan_pura.db';
  static const int _databaseVersion = 1;
  static const String tablePura = 'pura';

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, _databaseName);

    return openDatabase(
      path,
      version: _databaseVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $tablePura (
            id            INTEGER PRIMARY KEY AUTOINCREMENT,
            nama          TEXT NOT NULL,
            lokasi        TEXT NOT NULL,
            tanggal_acuan TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<List<Pura>> getAllPura() async {
    final db = await database;
    final maps = await db.query(tablePura, orderBy: 'id DESC');
    return maps.map(Pura.fromMap).toList();
  }

  Future<Pura?> getPuraById(int id) async {
    final db = await database;
    final maps = await db.query(
      tablePura,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (maps.isEmpty) return null;
    return Pura.fromMap(maps.first);
  }

  Future<int> insertPura(Pura pura) async {
    final db = await database;
    return db.insert(
      tablePura,
      pura.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<int> updatePura(Pura pura) async {
    if (pura.id == null) {
      throw ArgumentError('ID pura tidak boleh null saat memperbarui data.');
    }
    final db = await database;
    return db.update(
      tablePura,
      pura.toMap(),
      where: 'id = ?',
      whereArgs: [pura.id],
    );
  }

  Future<int> deletePura(int id) async {
    final db = await database;
    return db.delete(
      tablePura,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}
