import 'package:flutter/material.dart';

class TimerControls extends StatelessWidget {
  const TimerControls({
    super.key,
    required this.isRunning,
    required this.canReset,
    required this.onStart,
    required this.onPause,
    required this.onReset,
    required this.onSkip,
    this.alignment = WrapAlignment.start,
  });

  final bool isRunning;
  final bool canReset;
  final VoidCallback? onStart;
  final VoidCallback onPause;
  final VoidCallback onReset;
  final VoidCallback onSkip;
  final WrapAlignment alignment;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: alignment,
      spacing: 12,
      runSpacing: 12,
      children: [
        FilledButton.icon(
          onPressed: isRunning ? onPause : onStart,
          icon: Icon(
            isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded,
          ),
          label: Text(isRunning ? 'Duraklat' : 'Başlat'),
        ),
        OutlinedButton.icon(
          onPressed: canReset ? onReset : null,
          icon: const Icon(Icons.restart_alt_rounded),
          label: const Text('Sıfırla'),
        ),
        OutlinedButton.icon(
          onPressed: onSkip,
          icon: const Icon(Icons.skip_next_rounded),
          label: const Text('Geç'),
        ),
      ],
    );
  }
}
