import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class Databaseservice {
  static final Databaseservice instance = Databaseservice._init();
  static Database? _database;

  Databaseservice._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb('meds.db');
    return _database!;
  }

  Future<Database> _initDb(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE medications (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        dosage TEXT NOT NULL,
        unit TEXT NOT NULL,
        mealTime TEXT NOT NULL,
        scheduledTime TEXT NOT NULL,
        imagePath TEXT NOT NULL,
        isCompleted INTEGER NOT NULL DEFAULT 0
      )
    ''');
  }

  Future<int> insertMedication(Map<String, dynamic> row) async {
    Database db = await instance.database;
    return await db.insert('medications', row);
  }

  Future<List<Map<String, dynamic>>> queryAllRows() async {
    final db = await instance.database;
    return await db.query('medications', orderBy: 'scheduledTime ASC');
  }

  Future<int> updateStatus(int id, bool isDone) async {
    final db = await instance.database;
    return await db.update(
      'medications',
      {'isCompleted': isDone ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteMedication(int id) async {
    final db = await instance.database;
    return await db.delete('medications', where: 'id = ?', whereArgs: [id]);
  }
}
