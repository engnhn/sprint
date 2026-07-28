class SessionStats {
  const SessionStats({
    required this.dateKey,
    this.completedFocusSessions = 0,
    this.completedBreaks = 0,
  });

  final String dateKey;
  final int completedFocusSessions;
  final int completedBreaks;

  SessionStats copyWith({
    String? dateKey,
    int? completedFocusSessions,
    int? completedBreaks,
  }) {
    return SessionStats(
      dateKey: dateKey ?? this.dateKey,
      completedFocusSessions:
          completedFocusSessions ?? this.completedFocusSessions,
      completedBreaks: completedBreaks ?? this.completedBreaks,
    );
  }
}
