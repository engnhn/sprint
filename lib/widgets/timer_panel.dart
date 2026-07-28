import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../controllers/pomodoro_controller.dart';
import '../theme/app_theme.dart';
import 'panel_card.dart';
import 'status_badge.dart';
import 'timer_controls.dart';
import 'timer_dial.dart';

class TimerPanel extends StatelessWidget {
  const TimerPanel({
    super.key,
    required this.controller,
    required this.onStart,
    required this.onPause,
    required this.onReset,
    required this.onSkip,
  });

  final PomodoroController controller;
  final VoidCallback onStart;
  final VoidCallback onPause;
  final VoidCallback onReset;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return PanelCard(
      padding: 28,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              StatusBadge(label: controller.mode.label),
              const Spacer(),
              Text(
                controller.isRunning ? 'Çalışıyor' : 'Hazır',
                style: textTheme.bodyMedium?.copyWith(
                  color: controller.isRunning
                      ? AppTheme.green
                      : AppTheme.mutedInk,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 34),
          LayoutBuilder(
            builder: (context, constraints) {
              final side = math.min(360.0, constraints.maxWidth);
              return Center(
                child: TimerDial(
                  remaining: controller.remaining,
                  progress: controller.progress,
                  size: side,
                  timeSize: side < 320 ? 58 : 76,
                  strokeWidth: 14,
                ),
              );
            },
          ),
          const SizedBox(height: 34),
          TimerControls(
            isRunning: controller.isRunning,
            canReset: controller.hasProgress,
            onStart: onStart,
            onPause: onPause,
            onReset: onReset,
            onSkip: onSkip,
          ),
        ],
      ),
    );
  }
}

class FocusTimerPanel extends StatelessWidget {
  const FocusTimerPanel({
    super.key,
    required this.controller,
    required this.onPause,
    required this.onReset,
    required this.onSkip,
  });

  final PomodoroController controller;
  final VoidCallback onPause;
  final VoidCallback onReset;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableHeight = constraints.maxHeight - 92;
        final shortestSide = math.min(constraints.maxWidth, availableHeight);
        final dialSide = shortestSide.clamp(320.0, 680.0).toDouble();

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TimerDial(
                  remaining: controller.remaining,
                  progress: controller.progress,
                  size: dialSide,
                  timeSize: dialSide < 500 ? 92 : 128,
                  strokeWidth: 16,
                ),
                const SizedBox(height: 28),
                TimerControls(
                  alignment: WrapAlignment.center,
                  isRunning: true,
                  canReset: true,
                  onStart: null,
                  onPause: onPause,
                  onReset: onReset,
                  onSkip: onSkip,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
