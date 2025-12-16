import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/alert_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('securesight.db');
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

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE alerts (
        id TEXT PRIMARY KEY,
        threat_type TEXT NOT NULL,
        confidence REAL NOT NULL,
        timestamp INTEGER NOT NULL,
        image_url TEXT,
        user_action TEXT,
        is_dismissed INTEGER NOT NULL DEFAULT 0
      )
    ''');
  }

  Future<String> insertAlert(AlertModel alert) async {
    final db = await database;
    await db.insert(
      'alerts',
      alert.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    return alert.id;
  }

  Future<List<AlertModel>> getAllAlerts() async {
    final db = await database;
    final result = await db.query(
      'alerts',
      orderBy: 'timestamp DESC',
    );
    return result.map((map) => AlertModel.fromMap(map)).toList();
  }

  Future<List<AlertModel>> getAlertsByDate(DateTime date) async {
    final db = await database;
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final result = await db.query(
      'alerts',
      where: 'timestamp >= ? AND timestamp < ?',
      whereArgs: [
        startOfDay.millisecondsSinceEpoch,
        endOfDay.millisecondsSinceEpoch,
      ],
      orderBy: 'confidence DESC',
    );
    return result.map((map) => AlertModel.fromMap(map)).toList();
  }

  Future<AlertModel?> getAlertById(String id) async {
    final db = await database;
    final result = await db.query(
      'alerts',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) return null;
    return AlertModel.fromMap(result.first);
  }

  Future<int> updateAlert(AlertModel alert) async {
    final db = await database;
    return db.update(
      'alerts',
      alert.toMap(),
      where: 'id = ?',
      whereArgs: [alert.id],
    );
  }

  Future<int> deleteAlert(String id) async {
    final db = await database;
    return await db.delete(
      'alerts',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> getTodayAlertCount() async {
    final db = await database;
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);

    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM alerts WHERE timestamp >= ?',
      [startOfDay.millisecondsSinceEpoch],
    );

    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<DateTime?> getLastAlertTime() async {
    final db = await database;
    final result = await db.query(
      'alerts',
      columns: ['timestamp'],
      orderBy: 'timestamp DESC',
      limit: 1,
    );

    if (result.isEmpty) return null;
    return DateTime.fromMillisecondsSinceEpoch(result.first['timestamp'] as int);
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}
