import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class PomodoroTimerScreen extends StatefulWidget {
  const PomodoroTimerScreen({super.key});

  @override
  State<PomodoroTimerScreen> createState() => _PomodoroTimerScreenState();
}

enum _PomodoroMode { focus, shortBreak, longBreak }

extension on _PomodoroMode {
  String get label {
    switch (this) {
      case _PomodoroMode.focus:
        return 'Focus';
      case _PomodoroMode.shortBreak:
        return 'Short Break';
      case _PomodoroMode.longBreak:
        return 'Long Break';
    }
  }

  int get seconds {
    switch (this) {
      case _PomodoroMode.focus:
        return 25 * 60;
      case _PomodoroMode.shortBreak:
        return 5 * 60;
      case _PomodoroMode.longBreak:
        return 15 * 60;
    }
  }
}

class _PomodoroTimerScreenState extends State<PomodoroTimerScreen> {
  _PomodoroMode _mode = _PomodoroMode.focus;
  late int _secondsRemaining;
  Timer? _timer;
  bool _isRunning = false;
  int _sessionsCompleted = 0;

  @override
  void initState() {
    super.initState();
    _secondsRemaining = _mode.seconds;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _selectMode(_PomodoroMode mode) {
    setState(() {
      _mode = mode;
      _secondsRemaining = mode.seconds;
      _isRunning = false;
      _timer?.cancel();
    });
  }

  void _toggleTimer() {
    if (_isRunning) {
      _timer?.cancel();
      setState(() => _isRunning = false);
      return;
    }

    setState(() => _isRunning = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining <= 0) {
        timer.cancel();
        setState(() {
          _isRunning = false;
          if (_mode == _PomodoroMode.focus) _sessionsCompleted++;
        });
        return;
      }
      setState(() => _secondsRemaining--);
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _secondsRemaining = _mode.seconds;
    });
  }

  String get _formattedTime {
    final minutes = (_secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final progress = 1 - (_secondsRemaining / _mode.seconds);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Pomodoro Timer')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Mode selector chips
              Row(
                children: _PomodoroMode.values
                    .map(
                      (m) => Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: ChoiceChip(
                            label: Text(m.label, textAlign: TextAlign.center),
                            selected: _mode == m,
                            onSelected: (_) => _selectMode(m),
                            selectedColor: AppColors.primary,
                            backgroundColor: AppColors.surface,
                            labelStyle: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: _mode == m
                                  ? Colors.white
                                  : AppColors.textSecondary,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide(
                                  color: _mode == m
                                      ? AppColors.primary
                                      : AppColors.border),
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const Spacer(),
              // Large countdown ring
              SizedBox(
                width: 240,
                height: 240,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 240,
                      height: 240,
                      child: CircularProgressIndicator(
                        value: progress.clamp(0.0, 1.0),
                        strokeWidth: 12,
                        backgroundColor: AppColors.border,
                        valueColor:
                            const AlwaysStoppedAnimation(AppColors.primary),
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _formattedTime,
                          style: const TextStyle(
                            fontSize: 44,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _isRunning ? 'Stay Focused ✨' : _mode.label,
                          style: const TextStyle(
                              fontSize: 13, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Spacer(),
              // Controls
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _RoundControlButton(
                    icon: Icons.replay_rounded,
                    onTap: _resetTimer,
                    filled: false,
                  ),
                  const SizedBox(width: 20),
                  _RoundControlButton(
                    icon: _isRunning
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    onTap: _toggleTimer,
                    filled: true,
                    large: true,
                  ),
                  const SizedBox(width: 20),
                  _RoundControlButton(
                    icon: Icons.skip_next_rounded,
                    onTap: () => _selectMode(
                      _mode == _PomodoroMode.focus
                          ? _PomodoroMode.shortBreak
                          : _PomodoroMode.focus,
                    ),
                    filled: false,
                  ),
                ],
              ),
              const SizedBox(height: 28),
              // Session counter card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.pastelMint,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.local_fire_department_rounded,
                            color: AppColors.lowPriority),
                        SizedBox(width: 8),
                        Text('Sessions Completed',
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.w600)),
                      ],
                    ),
                    Text(
                      '$_sessionsCompleted',
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoundControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool filled;
  final bool large;

  const _RoundControlButton({
    required this.icon,
    required this.onTap,
    required this.filled,
    this.large = false,
  });

  @override
  Widget build(BuildContext context) {
    final size = large ? 72.0 : 52.0;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(size / 2),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: filled ? AppColors.primary : AppColors.surface,
          shape: BoxShape.circle,
          boxShadow: AppShadows.soft,
        ),
        child: Icon(
          icon,
          color: filled ? Colors.white : AppColors.primary,
          size: large ? 32 : 22,
        ),
      ),
    );
  }
}
