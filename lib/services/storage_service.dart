import 'package:shared_preferences/shared_preferences.dart';

import '../models/pomodoro_settings.dart';
import '../models/session_stats.dart';

class StorageService {
  const StorageService._(this._prefs);

  static const _focusMinutesKey = 'settings.focusMinutes';
  static const _shortBreakMinutesKey = 'settings.shortBreakMinutes';
  static const _longBreakMinutesKey = 'settings.longBreakMinutes';
  static const _longBreakEveryKey = 'settings.longBreakEvery';
  static const _statsDateKey = 'stats.date';
  static const _focusSessionsKey = 'stats.completedFocusSessions';
  static const _breaksKey = 'stats.completedBreaks';

  final SharedPreferences _prefs;

  static Future<StorageService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return StorageService._(prefs);
  }

  PomodoroSettings loadSettings() {
    return PomodoroSettings(
      focusMinutes: _prefs.getInt(_focusMinutesKey) ?? 25,
      shortBreakMinutes: _prefs.getInt(_shortBreakMinutesKey) ?? 5,
      longBreakMinutes: _prefs.getInt(_longBreakMinutesKey) ?? 15,
      longBreakEvery: _prefs.getInt(_longBreakEveryKey) ?? 4,
    );
  }

  Future<void> saveSettings(PomodoroSettings settings) async {
    await Future.wait([
      _prefs.setInt(_focusMinutesKey, settings.focusMinutes),
      _prefs.setInt(_shortBreakMinutesKey, settings.shortBreakMinutes),
      _prefs.setInt(_longBreakMinutesKey, settings.longBreakMinutes),
      _prefs.setInt(_longBreakEveryKey, settings.longBreakEvery),
    ]);
  }

  SessionStats loadTodayStats() {
    final today = _todayKey();
    final storedDate = _prefs.getString(_statsDateKey);
    if (storedDate != today) {
      return SessionStats(dateKey: today);
    }

    return SessionStats(
      dateKey: today,
      completedFocusSessions: _prefs.getInt(_focusSessionsKey) ?? 0,
      completedBreaks: _prefs.getInt(_breaksKey) ?? 0,
    );
  }

  Future<void> saveTodayStats(SessionStats stats) async {
    await Future.wait([
      _prefs.setString(_statsDateKey, stats.dateKey),
      _prefs.setInt(_focusSessionsKey, stats.completedFocusSessions),
      _prefs.setInt(_breaksKey, stats.completedBreaks),
    ]);
  }

  static String _todayKey() {
    final now = DateTime.now();
    final month = now.month.toString().padLeft(2, '0');
    final day = now.day.toString().padLeft(2, '0');
    return '${now.year}-$month-$day';
  }
}
