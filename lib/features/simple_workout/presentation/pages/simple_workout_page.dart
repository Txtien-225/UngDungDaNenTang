import 'dart:async';

import 'package:flutter/material.dart';
import 'package:vital_up/core/theme/app_theme.dart';
import 'package:vital_up/core/widgets/app_buttons.dart';
import 'package:vital_up/core/widgets/app_card.dart';
import 'package:vital_up/core/widgets/app_page_header.dart';
import 'package:vital_up/core/widgets/app_scaffold.dart';
import 'package:vital_up/core/widgets/app_section_header.dart';
import 'package:vital_up/features/simple_workout/domain/simple_exercise.dart';

enum _WorkoutStatus { ready, running, paused, completed }

/// Simple workout screen: pick a sample exercise and control a countdown timer
/// with Start / Pause / Done.
class SimpleWorkoutPage extends StatefulWidget {
  final List<SimpleExercise> exercises;

  const SimpleWorkoutPage({super.key, this.exercises = kSimpleExercises});

  @override
  State<SimpleWorkoutPage> createState() => _SimpleWorkoutPageState();
}

class _SimpleWorkoutPageState extends State<SimpleWorkoutPage> {
  late SimpleExercise _selected;
  late int _remainingSeconds;
  int _elapsedSeconds = 0;
  _WorkoutStatus _status = _WorkoutStatus.ready;
  Timer? _timer;
  String? _completedSummary;

  @override
  void initState() {
    super.initState();
    _selected = widget.exercises.first;
    _remainingSeconds = _selected.durationSeconds;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _selectExercise(SimpleExercise exercise) {
    _timer?.cancel();
    setState(() {
      _selected = exercise;
      _remainingSeconds = exercise.durationSeconds;
      _elapsedSeconds = 0;
      _status = _WorkoutStatus.ready;
      _completedSummary = null;
    });
  }

  void _startOrResume() {
    if (_status == _WorkoutStatus.running) return;
    setState(() {
      if (_status == _WorkoutStatus.completed || _remainingSeconds <= 0) {
        _remainingSeconds = _selected.durationSeconds;
        _elapsedSeconds = 0;
      }
      _status = _WorkoutStatus.running;
      _completedSummary = null;
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_remainingSeconds <= 1) {
        _finishWorkout(reachedZero: true);
      } else {
        setState(() {
          _remainingSeconds -= 1;
          _elapsedSeconds += 1;
        });
      }
    });
  }

  void _pause() {
    if (_status != _WorkoutStatus.running) return;
    _timer?.cancel();
    setState(() {
      _status = _WorkoutStatus.paused;
    });
  }

  void _finishWorkout({bool reachedZero = false}) {
    _timer?.cancel();
    final doneSeconds = reachedZero
        ? _selected.durationSeconds
        : _elapsedSeconds;
    setState(() {
      if (reachedZero) {
        _remainingSeconds = 0;
        _elapsedSeconds = _selected.durationSeconds;
      }
      _status = _WorkoutStatus.completed;
      _completedSummary =
          'Đã xong ${_selected.name} (${formatWorkoutTime(doneSeconds)})';
    });
  }

  String get _statusLabel => switch (_status) {
    _WorkoutStatus.ready => 'Sẵn sàng',
    _WorkoutStatus.running => 'Đang tập',
    _WorkoutStatus.paused => 'Tạm dừng',
    _WorkoutStatus.completed => 'Hoàn thành',
  };

  double get _progress {
    if (_selected.durationSeconds <= 0) return 0;
    return (_selected.durationSeconds - _remainingSeconds) /
        _selected.durationSeconds;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final v = context.vColors;
    final isRunning = _status == _WorkoutStatus.running;
    final isPaused = _status == _WorkoutStatus.paused;
    final isCompleted = _status == _WorkoutStatus.completed;

    return AppScaffold(
      header: const AppPageHeader(
        title: 'Tập luyện nhanh',
        subtitle: 'Chọn bài tập và bấm giờ',
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: v.primaryTint,
                        borderRadius: BorderRadius.circular(
                          AppDimens.radiusToast,
                        ),
                      ),
                      child: Icon(_selected.icon, color: colors.primary),
                    ),
                    const SizedBox(width: AppDimens.space12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _selected.name,
                            style: context.text.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: AppDimens.space2),
                          Text(
                            _statusLabel,
                            style: context.text.bodySmall?.copyWith(
                              color: isCompleted
                                  ? v.success
                                  : isRunning
                                  ? colors.primary
                                  : v.grayText,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimens.space8),
                Text(
                  _selected.description,
                  style: context.text.bodyMedium?.copyWith(color: v.grayText),
                ),
                const SizedBox(height: AppDimens.space20),
                Center(
                  child: Text(
                    formatWorkoutTime(_remainingSeconds),
                    key: const Key('simple_workout_timer'),
                    style: context.text.displayMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                const SizedBox(height: AppDimens.space12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppDimens.radiusPill),
                  child: LinearProgressIndicator(
                    value: _progress.clamp(0.0, 1.0),
                    minHeight: AppDimens.progressHeight,
                    backgroundColor: v.track,
                    color: isCompleted ? v.success : colors.primary,
                  ),
                ),
                if (_completedSummary != null) ...[
                  const SizedBox(height: AppDimens.space12),
                  Container(
                    padding: const EdgeInsets.all(AppDimens.space12),
                    decoration: BoxDecoration(
                      color: v.successTint,
                      borderRadius: BorderRadius.circular(AppDimens.radiusToast),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle_rounded,
                          color: v.success,
                          size: AppDimens.iconSm,
                        ),
                        const SizedBox(width: AppDimens.space8),
                        Expanded(
                          child: Text(
                            _completedSummary!,
                            style: context.text.bodyMedium?.copyWith(
                              color: colors.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: AppDimens.space16),
                Row(
                  children: [
                    Expanded(
                      child: AppPrimaryButton(
                        label: isRunning
                            ? 'Tạm dừng'
                            : isPaused
                            ? 'Tiếp tục'
                            : isCompleted
                            ? 'Tập lại'
                            : 'Bắt đầu',
                        leadingIcon: Icon(
                          isRunning
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded,
                        ),
                        onTap: isRunning ? _pause : _startOrResume,
                      ),
                    ),
                    const SizedBox(width: AppDimens.space12),
                    Expanded(
                      child: AppSecondaryButton(
                        label: 'Xong',
                        leadingIcon: const Icon(Icons.check_rounded),
                        enabled: isRunning || isPaused,
                        onTap: _finishWorkout,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimens.sectionGap),
          const AppSectionHeader('Bài tập mẫu'),
          for (final exercise in widget.exercises) ...[
            _ExerciseTile(
              exercise: exercise,
              selected: exercise.id == _selected.id,
              onTap: () => _selectExercise(exercise),
            ),
            const SizedBox(height: AppDimens.space8),
          ],
        ],
      ),
    );
  }
}

class _ExerciseTile extends StatelessWidget {
  final SimpleExercise exercise;
  final bool selected;
  final VoidCallback onTap;

  const _ExerciseTile({
    required this.exercise,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final v = context.vColors;

    return AppCard(
      sheen: false,
      onTap: onTap,
      borderColor: selected ? colors.primary : null,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: selected ? v.primaryTint : v.glassFill,
              borderRadius: BorderRadius.circular(AppDimens.radiusToast),
            ),
            child: Icon(
              exercise.icon,
              color: selected ? colors.primary : v.grayText,
              size: AppDimens.iconMd,
            ),
          ),
          const SizedBox(width: AppDimens.space12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exercise.name,
                  style: context.text.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppDimens.space2),
                Text(
                  exercise.description,
                  style: context.text.bodySmall?.copyWith(color: v.grayText),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppDimens.space8),
          Text(
            exercise.formattedDuration,
            style: context.text.labelLarge?.copyWith(
              color: selected ? colors.primary : v.grayText,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
