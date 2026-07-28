import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/pomodoro_settings.dart';
import '../models/session_stats.dart';

class PomodoroController extends ChangeNotifier {
  PomodoroController({
    required PomodoroSettings settings,
    required SessionStats stats,
    required this.onSettingsChanged,
    required this.onStatsChanged,
  }) : _settings = settings,
       _stats = stats,
       _remaining = settings.durationFor(PomodoroMode.focus);

  final Future<void> Function(PomodoroSettings settings) onSettingsChanged;
  final Future<void> Function(SessionStats stats) onStatsChanged;

  Timer? _ticker;
  PomodoroSettings _settings;
  SessionStats _stats;
  PomodoroMode _mode = PomodoroMode.focus;
  Duration _remaining;
  bool _isRunning = false;
  int _cycleFocusCount = 0;

  PomodoroSettings get settings => _settings;
  SessionStats get stats => _stats;
  PomodoroMode get mode => _mode;
  Duration get remaining => _remaining;
  bool get isRunning => _isRunning;
  bool get hasProgress => _remaining != _settings.durationFor(_mode);

  double get progress {
    final totalSeconds = _settings.durationFor(_mode).inSeconds;
    if (totalSeconds == 0) return 0;
    final elapsedSeconds = totalSeconds - _remaining.inSeconds;
    return elapsedSeconds.clamp(0, totalSeconds) / totalSeconds;
  }

  void start() {
    if (_isRunning) return;
    _isRunning = true;
    _startTicker();
    notifyListeners();
  }

  void pause() {
    if (!_isRunning) return;
    _isRunning = false;
    _ticker?.cancel();
    notifyListeners();
  }

  void reset() {
    _ticker?.cancel();
    _isRunning = false;
    _remaining = _settings.durationFor(_mode);
    notifyListeners();
  }

  void skip() {
    _completeCurrentMode(keepRunning: _isRunning);
  }

  void updateSettings(PomodoroSettings settings) {
    _settings = settings;
    _remaining = settings.durationFor(_mode);
    _isRunning = false;
    _ticker?.cancel();
    onSettingsChanged(settings);
    notifyListeners();
  }

  void _tick() {
    if (_remaining.inSeconds <= 1) {
      _completeCurrentMode(keepRunning: true);
      return;
    }

    _remaining = _remaining - const Duration(seconds: 1);
    notifyListeners();
  }

  void _completeCurrentMode({required bool keepRunning}) {
    _ticker?.cancel();
    _isRunning = keepRunning;

    if (_mode == PomodoroMode.focus) {
      _cycleFocusCount += 1;
      _stats = _stats.copyWith(
        completedFocusSessions: _stats.completedFocusSessions + 1,
      );
      _mode = _cycleFocusCount % _settings.longBreakEvery == 0
          ? PomodoroMode.longBreak
          : PomodoroMode.shortBreak;
    } else {
      _stats = _stats.copyWith(completedBreaks: _stats.completedBreaks + 1);
      _mode = PomodoroMode.focus;
    }

    _remaining = _settings.durationFor(_mode);
    if (_isRunning) {
      _startTicker();
    }
    onStatsChanged(_stats);
    notifyListeners();
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }
}
