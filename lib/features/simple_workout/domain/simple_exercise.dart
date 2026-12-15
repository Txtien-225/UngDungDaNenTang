import 'package:flutter/material.dart';

/// A lightweight sample workout exercise with a fixed target duration.
class SimpleExercise {
  final String id;
  final String name;
  final String description;
  final int durationSeconds;
  final IconData icon;

  const SimpleExercise({
    required this.id,
    required this.name,
    required this.description,
    required this.durationSeconds,
    required this.icon,
  });

  String get formattedDuration => formatWorkoutTime(durationSeconds);
}

/// Formats a duration in seconds as `MM:SS`.
String formatWorkoutTime(int totalSeconds) {
  final clamped = totalSeconds < 0 ? 0 : totalSeconds;
  final minutes = clamped ~/ 60;
  final seconds = clamped % 60;
  final mm = minutes.toString().padLeft(2, '0');
  final ss = seconds.toString().padLeft(2, '0');
  return '$mm:$ss';
}

const List<SimpleExercise> kSimpleExercises = [
  SimpleExercise(
    id: 'push_up',
    name: 'Chống đẩy',
    description: 'Tập ngực, vai và tay sau cơ bản.',
    durationSeconds: 45,
    icon: Icons.fitness_center_rounded,
  ),
  SimpleExercise(
    id: 'squat',
    name: 'Squat',
    description: 'Tăng sức mạnh cơ đùi và mông.',
    durationSeconds: 60,
    icon: Icons.accessibility_new_rounded,
  ),
  SimpleExercise(
    id: 'plank',
    name: 'Plank',
    description: 'Giữ thân thẳng để siết cơ bụng và lưng.',
    durationSeconds: 45,
    icon: Icons.self_improvement_rounded,
  ),
  SimpleExercise(
    id: 'jumping_jacks',
    name: 'Jumping Jacks',
    description: 'Bật nhảy cardio làm nóng toàn thân.',
    durationSeconds: 60,
    icon: Icons.directions_run_rounded,
  ),
  SimpleExercise(
    id: 'crunch',
    name: 'Gập bụng',
    description: 'Tập trung nhóm cơ bụng trước.',
    durationSeconds: 45,
    icon: Icons.airline_seat_flat_angled_rounded,
  ),
  SimpleExercise(
    id: 'stretch',
    name: 'Giãn cơ',
    description: 'Thả lỏng cơ bắp và điều hòa nhịp thở.',
    durationSeconds: 60,
    icon: Icons.spa_rounded,
  ),
];
