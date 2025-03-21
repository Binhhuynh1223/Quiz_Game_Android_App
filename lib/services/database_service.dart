// lib/services/database_service.dart
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'trivia_game.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE statistics (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            quizzes_taken INTEGER DEFAULT 0,
            perfect_quizzes INTEGER DEFAULT 0
          )
        ''');
        // Thêm bản ghi mặc định
        await db.insert('statistics', {
          'quizzes_taken': 0,
          'perfect_quizzes': 0,
        });
      },
    );
  }

  // Lấy dữ liệu thống kê
  Future<Map<String, int>> getStatistics() async {
    final db = await database;
    final result = await db.query('statistics', limit: 1);
    if (result.isNotEmpty) {
      return {
        'quizzes_taken': result.first['quizzes_taken'] as int,
        'perfect_quizzes': result.first['perfect_quizzes'] as int,
      };
    }
    return {'quizzes_taken': 0, 'perfect_quizzes': 0};
  }

  // Cập nhật thống kê sau mỗi phiên chơi
  Future<void> updateStatistics({required bool isPerfect}) async {
    final db = await database;
    final currentStats = await getStatistics();

    final newQuizzesTaken = currentStats['quizzes_taken']! + 1;
    final newPerfectQuizzes =
        currentStats['perfect_quizzes']! + (isPerfect ? 1 : 0);

    await db.update(
      'statistics',
      {
        'quizzes_taken': newQuizzesTaken,
        'perfect_quizzes': newPerfectQuizzes,
      },
      where: 'id = ?',
      whereArgs: [1], // Chỉ có 1 bản ghi trong bảng
    );
  }
}
