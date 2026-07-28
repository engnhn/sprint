import 'package:flutter/material.dart';

import '../controllers/pomodoro_controller.dart';
import '../models/pomodoro_settings.dart';
import '../theme/app_theme.dart';
import 'panel_card.dart';

class SettingsPanel extends StatefulWidget {
  const SettingsPanel({super.key, required this.controller});

  final PomodoroController controller;

  @override
  State<SettingsPanel> createState() => _SettingsPanelState();
}

class _SettingsPanelState extends State<SettingsPanel> {
  late PomodoroSettings _draft;

  @override
  void initState() {
    super.initState();
    _draft = widget.controller.settings;
  }

  @override
  void didUpdateWidget(covariant SettingsPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller.settings != widget.controller.settings) {
      _draft = widget.controller.settings;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PanelCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ayarlar',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          _MinuteStepper(
            label: 'Odak süresi',
            value: _draft.focusMinutes,
            min: 5,
            max: 90,
            onChanged: (value) {
              setState(() => _draft = _draft.copyWith(focusMinutes: value));
            },
          ),
          _MinuteStepper(
            label: 'Kısa mola',
            value: _draft.shortBreakMinutes,
            min: 1,
            max: 30,
            onChanged: (value) {
              setState(
                () => _draft = _draft.copyWith(shortBreakMinutes: value),
              );
            },
          ),
          _MinuteStepper(
            label: 'Uzun mola',
            value: _draft.longBreakMinutes,
            min: 5,
            max: 60,
            onChanged: (value) {
              setState(() => _draft = _draft.copyWith(longBreakMinutes: value));
            },
          ),
          _MinuteStepper(
            label: 'Uzun mola aralığı',
            suffix: 'sprint',
            value: _draft.longBreakEvery,
            min: 2,
            max: 8,
            onChanged: (value) {
              setState(() => _draft = _draft.copyWith(longBreakEvery: value));
            },
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _draft == widget.controller.settings
                  ? null
                  : () => widget.controller.updateSettings(_draft),
              icon: const Icon(Icons.save_outlined),
              label: const Text('Kaydet'),
            ),
          ),
        ],
      ),
    );
  }
}

class _MinuteStepper extends StatelessWidget {
  const _MinuteStepper({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.suffix = 'dk',
  });

  final String label;
  final int value;
  final int min;
  final int max;
  final String suffix;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppTheme.mutedInk),
            ),
          ),
          _IconStepButton(
            icon: Icons.remove_rounded,
            onPressed: value > min ? () => onChanged(value - 1) : null,
          ),
          SizedBox(
            width: 78,
            child: Text(
              '$value $suffix',
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
          _IconStepButton(
            icon: Icons.add_rounded,
            onPressed: value < max ? () => onChanged(value + 1) : null,
          ),
        ],
      ),
    );
  }
}

class _IconStepButton extends StatelessWidget {
  const _IconStepButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton.outlined(
      onPressed: onPressed,
      icon: Icon(icon),
      style: IconButton.styleFrom(
        fixedSize: const Size.square(36),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        side: const BorderSide(color: AppTheme.border),
      ),
    );
  }
}
