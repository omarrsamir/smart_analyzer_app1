import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/analysis_model.dart';

class DBService {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'analysis.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE analysis(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            type TEXT,
            input TEXT,
            result TEXT,
            date TEXT
          )
        ''');
      },
    );
  }

  Future<void> insertAnalysis(AnalysisModel model) async {
    final db = await database;
    await db.insert('analysis', model.toMap());
  }

  Future<List<AnalysisModel>> getAllAnalysis() async {
    final db = await database;
    final List<Map<String, dynamic>> maps =
    await db.query('analysis', orderBy: 'id DESC');

    return maps.map((e) => AnalysisModel(
      id: e['id'],
      type: e['type'],
      input: e['input'],
      result: e['result'],
      date: e['date'],
    )).toList();
  }
}
