import 'package:flutter/material.dart';

import '../controllers/pomodoro_controller.dart';
import '../theme/app_theme.dart';
import 'settings_panel.dart';
import 'stats_panel.dart';
import 'timer_panel.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.controller});

  final PomodoroController controller;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  bool _isFocusView = false;

  void _startFocus() {
    widget.controller.start();
    setState(() => _isFocusView = true);
  }

  void _pauseFocus() {
    widget.controller.pause();
    setState(() => _isFocusView = false);
  }

  void _resetFocus() {
    widget.controller.reset();
    setState(() => _isFocusView = false);
  }

  void _skipMode() {
    widget.controller.skip();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.all(_isFocusView ? 32 : 24),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (_isFocusView) {
                    return FocusTimerPanel(
                      controller: widget.controller,
                      onPause: _pauseFocus,
                      onReset: _resetFocus,
                      onSkip: _skipMode,
                    );
                  }

                  final isWide = constraints.maxWidth >= 920;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _Header(),
                      const SizedBox(height: 20),
                      Expanded(
                        child: isWide
                            ? Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: TimerPanel(
                                      controller: widget.controller,
                                      onStart: _startFocus,
                                      onPause: _pauseFocus,
                                      onReset: _resetFocus,
                                      onSkip: _skipMode,
                                    ),
                                  ),
                                  const SizedBox(width: 18),
                                  SizedBox(
                                    width: 340,
                                    child: _SideRail(
                                      controller: widget.controller,
                                    ),
                                  ),
                                ],
                              )
                            : ListView(
                                children: [
                                  TimerPanel(
                                    controller: widget.controller,
                                    onStart: _startFocus,
                                    onPause: _pauseFocus,
                                    onReset: _resetFocus,
                                    onSkip: _skipMode,
                                  ),
                                  const SizedBox(height: 18),
                                  _SideRail(controller: widget.controller),
                                ],
                              ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return SizedBox(
      height: 44,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.hourglass_top_rounded,
                color: AppTheme.accent,
                size: 26,
              ),
              const SizedBox(width: 10),
              Text(
                'Sprint',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SideRail extends StatelessWidget {
  const _SideRail({required this.controller});

  final PomodoroController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StatsPanel(controller: controller),
        const SizedBox(height: 18),
        SettingsPanel(controller: controller),
      ],
    );
  }
}
