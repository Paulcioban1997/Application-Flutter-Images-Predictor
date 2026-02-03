import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('predictions.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE predictions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        image_path TEXT,
        label TEXT,
        confidence REAL,
        date TEXT,
        feedback INTEGER DEFAULT 0
      )
    ''');
  }

  Future<int> insertPrediction(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.insert('predictions', row);
  }

  Future<List<Map<String, dynamic>>> queryAllPredictions() async {
    final db = await instance.database;
    return await db.query('predictions', orderBy: 'date DESC');
  }

  Future<int> deletePrediction(int id) async {
    final db = await instance.database;
    return await db.delete(
      'predictions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> updateFeedback(int id, int feedback) async {
    final db = await instance.database;
    return await db.update(
      'predictions',
      {'feedback': feedback},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<Map<String, dynamic>> getStats() async {
    final db = await instance.database;
    final total = Sqflite.firstIntValue(
            await db.rawQuery('SELECT COUNT(*) FROM predictions')) ??
        0;
    final avgConf =
        (await db.rawQuery('SELECT AVG(confidence) FROM predictions'))
                .first
                .values
                .first ??
            0.0;
    final mostPredicted = await db.rawQuery(
        'SELECT label, COUNT(label) as count FROM predictions GROUP BY label ORDER BY count DESC LIMIT 1');

    return {
      'total': total,
      'avgConfidence': avgConf,
      'topClass':
          mostPredicted.isNotEmpty ? mostPredicted.first['label'] : 'Aucune',
    };
  }

  Future<int> clearHistory() async {
    final db = await instance.database;
    return await db.delete('predictions');
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
