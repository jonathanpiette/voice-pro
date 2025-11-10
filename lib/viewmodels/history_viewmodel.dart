import 'package:flutter/foundation.dart';
import '../models/session.dart';
import '../data/history_database.dart';

/// ViewModel for the History screen
class HistoryViewModel extends ChangeNotifier {
  final HistoryDatabase _historyDatabase;

  HistoryViewModel({
    required HistoryDatabase historyDatabase,
  }) : _historyDatabase = historyDatabase;

  List<Session> _sessions = [];
  bool _isLoading = false;
  String? _error;
  Map<String, dynamic>? _statistics;

  List<Session> get sessions => _sessions;
  bool get isLoading => _isLoading;
  String? get error => _error;
  Map<String, dynamic>? get statistics => _statistics;

  /// Load all sessions
  Future<void> loadSessions() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _sessions = await _historyDatabase.getAllSessions();
      _error = null;
    } catch (e) {
      _error = 'Failed to load sessions: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Load recent sessions
  Future<void> loadRecentSessions(int limit) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _sessions = await _historyDatabase.getRecentSessions(limit);
      _error = null;
    } catch (e) {
      _error = 'Failed to load recent sessions: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Load statistics for a date range
  Future<void> loadStatistics(DateTime startDate, DateTime endDate) async {
    try {
      _statistics = await _historyDatabase.getStatistics(startDate, endDate);
      notifyListeners();
    } catch (e) {
      _error = 'Failed to load statistics: $e';
      notifyListeners();
    }
  }

  /// Load statistics for the last 7 days
  Future<void> loadWeeklyStatistics() async {
    final endDate = DateTime.now();
    final startDate = endDate.subtract(const Duration(days: 7));
    await loadStatistics(startDate, endDate);
  }

  /// Load statistics for the last 30 days
  Future<void> loadMonthlyStatistics() async {
    final endDate = DateTime.now();
    final startDate = endDate.subtract(const Duration(days: 30));
    await loadStatistics(startDate, endDate);
  }

  /// Get total practice time
  Future<String> getTotalPracticeTime() async {
    try {
      final totalSeconds =
          await _historyDatabase.getTotalPracticeTimeSeconds();
      return _formatDuration(totalSeconds);
    } catch (e) {
      return 'N/A';
    }
  }

  /// Get session count
  Future<int> getSessionCount() async {
    try {
      return await _historyDatabase.getSessionCount();
    } catch (e) {
      return 0;
    }
  }

  /// Delete a session
  Future<void> deleteSession(String sessionId) async {
    try {
      await _historyDatabase.deleteSession(sessionId);
      _sessions.removeWhere((session) => session.id == sessionId);
      notifyListeners();
    } catch (e) {
      _error = 'Failed to delete session: $e';
      notifyListeners();
    }
  }

  /// Clear all sessions
  Future<void> clearAllSessions() async {
    try {
      await _historyDatabase.clearAllSessions();
      _sessions.clear();
      _statistics = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to clear sessions: $e';
      notifyListeners();
    }
  }

  /// Format duration in seconds to readable string
  String _formatDuration(int totalSeconds) {
    final hours = totalSeconds ~/ 3600;
    final minutes = (totalSeconds % 3600) ~/ 60;
    final seconds = totalSeconds % 60;

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else if (minutes > 0) {
      return '${minutes}m ${seconds}s';
    } else {
      return '${seconds}s';
    }
  }

  /// Group sessions by date
  Map<DateTime, List<Session>> get sessionsByDate {
    final grouped = <DateTime, List<Session>>{};

    for (final session in _sessions) {
      final date = DateTime(
        session.startTime.year,
        session.startTime.month,
        session.startTime.day,
      );

      if (!grouped.containsKey(date)) {
        grouped[date] = [];
      }
      grouped[date]!.add(session);
    }

    return grouped;
  }
}
