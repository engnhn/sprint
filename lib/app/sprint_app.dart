import 'package:flutter/material.dart';

import '../controllers/pomodoro_controller.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/app_shell.dart';

class SprintApp extends StatefulWidget {
  const SprintApp({super.key});

  @override
  State<SprintApp> createState() => _SprintAppState();
}

class _SprintAppState extends State<SprintApp> {
  late final StorageService _storage;
  PomodoroController? _controller;

  @override
  void initState() {
    super.initState();
    _loadAppState();
  }

  Future<void> _loadAppState() async {
    _storage = await StorageService.create();
    final settings = _storage.loadSettings();
    final stats = _storage.loadTodayStats();

    final controller = PomodoroController(
      settings: settings,
      stats: stats,
      onSettingsChanged: _storage.saveSettings,
      onStatsChanged: _storage.saveTodayStats,
    );

    if (!mounted) return;
    setState(() => _controller = controller);
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sprint',
      theme: AppTheme.dark(),
      home: _controller == null
          ? const _StartupScreen()
          : AppShell(controller: _controller!),
    );
  }
}

class _StartupScreen extends StatelessWidget {
  const _StartupScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: SizedBox.square(
          dimension: 32,
          child: CircularProgressIndicator(strokeWidth: 3),
        ),
      ),
    );
  }
}
