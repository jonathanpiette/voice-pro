import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/session.dart';

/// SQLite database for storing training session history
class HistoryDatabase {
  static final HistoryDatabase _instance = HistoryDatabase._internal();
  static Database? _database;

  factory HistoryDatabase() => _instance;

  HistoryDatabase._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'vocal_trainer.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE sessions (
        id TEXT PRIMARY KEY,
        startTime INTEGER NOT NULL,
        endTime INTEGER NOT NULL,
        type TEXT NOT NULL,
        contentId TEXT NOT NULL,
        contentName TEXT NOT NULL,
        tempo INTEGER NOT NULL,
        transposeOffset INTEGER NOT NULL,
        volume REAL NOT NULL
      )
    ''');

    // Create index for faster queries by date
    await db.execute('''
      CREATE INDEX idx_sessions_startTime ON sessions(startTime DESC)
    ''');
  }

  /// Insert a new session
  Future<void> insertSession(Session session) async {
    final db = await database;
    await db.insert(
      'sessions',
      session.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Get all sessions, ordered by most recent first
  Future<List<Session>> getAllSessions() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'sessions',
      orderBy: 'startTime DESC',
    );
    return maps.map((map) => Session.fromMap(map)).toList();
  }

  /// Get sessions within a date range
  Future<List<Session>> getSessionsInRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'sessions',
      where: 'startTime >= ? AND startTime <= ?',
      whereArgs: [
        startDate.millisecondsSinceEpoch,
        endDate.millisecondsSinceEpoch,
      ],
      orderBy: 'startTime DESC',
    );
    return maps.map((map) => Session.fromMap(map)).toList();
  }

  /// Get recent sessions (last N sessions)
  Future<List<Session>> getRecentSessions(int limit) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'sessions',
      orderBy: 'startTime DESC',
      limit: limit,
    );
    return maps.map((map) => Session.fromMap(map)).toList();
  }

  /// Get total practice time in seconds
  Future<int> getTotalPracticeTimeSeconds() async {
    final db = await database;
    final result = await db.rawQuery('''
      SELECT SUM(endTime - startTime) as totalMillis FROM sessions
    ''');

    if (result.isEmpty || result.first['totalMillis'] == null) {
      return 0;
    }

    final totalMillis = result.first['totalMillis'] as int;
    return totalMillis ~/ 1000; // Convert to seconds
  }

  /// Get session count
  Future<int> getSessionCount() async {
    final db = await database;
    final result = await db.rawQuery('SELECT COUNT(*) as count FROM sessions');
    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Get statistics for a specific date range
  Future<Map<String, dynamic>> getStatistics(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final sessions = await getSessionsInRange(startDate, endDate);

    int totalSeconds = 0;
    int exerciseCount = 0;
    int flowCount = 0;

    for (final session in sessions) {
      totalSeconds += session.durationSeconds;
      if (session.type == SessionType.exercise) {
        exerciseCount++;
      } else {
        flowCount++;
      }
    }

    return {
      'totalSessions': sessions.length,
      'totalSeconds': totalSeconds,
      'exerciseCount': exerciseCount,
      'flowCount': flowCount,
      'averageSessionSeconds':
          sessions.isNotEmpty ? totalSeconds / sessions.length : 0,
    };
  }

  /// Delete a session by ID
  Future<void> deleteSession(String id) async {
    final db = await database;
    await db.delete(
      'sessions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Delete all sessions (use with caution)
  Future<void> clearAllSessions() async {
    final db = await database;
    await db.delete('sessions');
  }

  /// Close the database
  Future<void> close() async {
    final db = await database;
    await db.close();
    _database = null;
  }
}
