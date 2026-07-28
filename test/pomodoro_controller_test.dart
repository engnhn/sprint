import 'package:flutter_test/flutter_test.dart';
import 'package:sprint/controllers/pomodoro_controller.dart';
import 'package:sprint/models/pomodoro_settings.dart';
import 'package:sprint/models/session_stats.dart';

void main() {
  test('completing focus session moves to short break and records stats', () {
    var savedStats = const SessionStats(dateKey: '2026-07-28');
    final controller = PomodoroController(
      settings: const PomodoroSettings(longBreakEvery: 4),
      stats: savedStats,
      onSettingsChanged: (_) async {},
      onStatsChanged: (stats) async => savedStats = stats,
    );

    controller.skip();

    expect(controller.mode, PomodoroMode.shortBreak);
    expect(controller.stats.completedFocusSessions, 1);
    expect(savedStats.completedFocusSessions, 1);
    controller.dispose();
  });

  test('long break starts after configured focus interval', () {
    final controller = PomodoroController(
      settings: const PomodoroSettings(longBreakEvery: 2),
      stats: const SessionStats(dateKey: '2026-07-28'),
      onSettingsChanged: (_) async {},
      onStatsChanged: (_) async {},
    );

    controller.skip();
    controller.skip();
    controller.skip();

    expect(controller.mode, PomodoroMode.longBreak);
    expect(controller.stats.completedFocusSessions, 2);
    expect(controller.stats.completedBreaks, 1);
    controller.dispose();
  });

  test('skipping while running continues the next mode', () {
    final controller = PomodoroController(
      settings: const PomodoroSettings(longBreakEvery: 4),
      stats: const SessionStats(dateKey: '2026-07-28'),
      onSettingsChanged: (_) async {},
      onStatsChanged: (_) async {},
    );

    controller.start();
    controller.skip();

    expect(controller.mode, PomodoroMode.shortBreak);
    expect(controller.isRunning, isTrue);
    controller.dispose();
  });
}
