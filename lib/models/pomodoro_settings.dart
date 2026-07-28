class PomodoroSettings {
  const PomodoroSettings({
    this.focusMinutes = 25,
    this.shortBreakMinutes = 5,
    this.longBreakMinutes = 15,
    this.longBreakEvery = 4,
  });

  final int focusMinutes;
  final int shortBreakMinutes;
  final int longBreakMinutes;
  final int longBreakEvery;

  PomodoroSettings copyWith({
    int? focusMinutes,
    int? shortBreakMinutes,
    int? longBreakMinutes,
    int? longBreakEvery,
  }) {
    return PomodoroSettings(
      focusMinutes: focusMinutes ?? this.focusMinutes,
      shortBreakMinutes: shortBreakMinutes ?? this.shortBreakMinutes,
      longBreakMinutes: longBreakMinutes ?? this.longBreakMinutes,
      longBreakEvery: longBreakEvery ?? this.longBreakEvery,
    );
  }

  Duration durationFor(PomodoroMode mode) {
    return switch (mode) {
      PomodoroMode.focus => Duration(minutes: focusMinutes),
      PomodoroMode.shortBreak => Duration(minutes: shortBreakMinutes),
      PomodoroMode.longBreak => Duration(minutes: longBreakMinutes),
    };
  }

  @override
  bool operator ==(Object other) {
    return other is PomodoroSettings &&
        other.focusMinutes == focusMinutes &&
        other.shortBreakMinutes == shortBreakMinutes &&
        other.longBreakMinutes == longBreakMinutes &&
        other.longBreakEvery == longBreakEvery;
  }

  @override
  int get hashCode {
    return Object.hash(
      focusMinutes,
      shortBreakMinutes,
      longBreakMinutes,
      longBreakEvery,
    );
  }
}

enum PomodoroMode {
  focus('Odak'),
  shortBreak('Kısa Mola'),
  longBreak('Uzun Mola');

  const PomodoroMode(this.label);

  final String label;
}
