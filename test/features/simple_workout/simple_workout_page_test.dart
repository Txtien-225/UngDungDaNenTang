import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vital_up/core/theme/app_theme.dart';
import 'package:vital_up/features/simple_workout/domain/simple_exercise.dart';
import 'package:vital_up/features/simple_workout/presentation/pages/simple_workout_page.dart';

import '../../helpers/pump_app.dart';

void main() {
  test('formatWorkoutTime formats seconds as MM:SS', () {
    expect(formatWorkoutTime(0), '00:00');
    expect(formatWorkoutTime(45), '00:45');
    expect(formatWorkoutTime(60), '01:00');
    expect(formatWorkoutTime(125), '02:05');
    expect(formatWorkoutTime(-3), '00:00');
  });

  group('SimpleWorkoutPage', () {
    const sampleExercises = [
      SimpleExercise(
        id: 'push_up',
        name: 'Chống đẩy',
        description: 'Tập ngực, vai và tay sau cơ bản.',
        durationSeconds: 3,
        icon: Icons.fitness_center_rounded,
      ),
      SimpleExercise(
        id: 'squat',
        name: 'Squat',
        description: 'Tăng sức mạnh cơ đùi và mông.',
        durationSeconds: 60,
        icon: Icons.accessibility_new_rounded,
      ),
    ];

    testWidgets('selects exercise, starts, pauses, and finishes early', (
      tester,
    ) async {
      await pumpPage(
        tester,
        const SimpleWorkoutPage(exercises: sampleExercises),
      );

      expect(find.byKey(const Key('simple_workout_timer')), findsOneWidget);
      expect(find.text('00:03'), findsWidgets);

      // Switch to Squat (60s).
      await tester.tap(find.text('Squat'));
      await tester.pump();
      expect(
        tester
            .widget<Text>(find.byKey(const Key('simple_workout_timer')))
            .data,
        '01:00',
      );

      // Start countdown and advance 2 seconds.
      await tester.tap(find.text('Bắt đầu'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      expect(
        tester
            .widget<Text>(find.byKey(const Key('simple_workout_timer')))
            .data,
        '00:58',
      );

      // Pause and ensure timer stops advancing.
      await tester.tap(find.text('Tạm dừng'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      expect(
        tester
            .widget<Text>(find.byKey(const Key('simple_workout_timer')))
            .data,
        '00:58',
      );
      expect(find.text('Tiếp tục'), findsOneWidget);

      // Finish workout.
      await tester.tap(find.text('Xong'));
      await tester.pump();
      expect(find.text('Hoàn thành'), findsOneWidget);
      expect(find.text('Đã xong Squat (00:02)'), findsOneWidget);
      expect(find.text('Tập lại'), findsOneWidget);
    });

    testWidgets('auto-completes when countdown reaches zero', (tester) async {
      await pumpPage(
        tester,
        const SimpleWorkoutPage(exercises: sampleExercises),
      );

      await tester.tap(find.text('Bắt đầu'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 3));

      expect(
        tester
            .widget<Text>(find.byKey(const Key('simple_workout_timer')))
            .data,
        '00:00',
      );
      expect(find.text('Hoàn thành'), findsOneWidget);
      expect(find.text('Đã xong Chống đẩy (00:03)'), findsOneWidget);
    });

    testWidgets('renders cleanly at max text scale in light and dark mode', (
      tester,
    ) async {
      for (final theme in [AppTheme.lightTheme, AppTheme.darkTheme]) {
        await pumpPage(
          tester,
          const SimpleWorkoutPage(),
          size: kSmallPhone,
          textScale: kMaxTextScale,
          theme: theme,
        );
        expect(tester.takeException(), isNull);
        expect(truncatedTexts(tester), isEmpty);
      }
    });
  });
}
