import 'package:flutter/material.dart';

import '../utils/duration_format.dart';

class TimerDial extends StatelessWidget {
  const TimerDial({
    super.key,
    required this.remaining,
    required this.progress,
    required this.size,
    required this.timeSize,
    required this.strokeWidth,
  });

  final Duration remaining;
  final double progress;
  final double size;
  final double timeSize;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: strokeWidth,
              strokeCap: StrokeCap.round,
            ),
          ),
          Text(
            formatDuration(remaining),
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              fontSize: timeSize,
              fontWeight: FontWeight.w800,
              letterSpacing: 0,
            ),
          ),
        ],
      ),
    );
  }
}
