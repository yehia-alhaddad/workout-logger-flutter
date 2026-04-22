import 'package:flutter_test/flutter_test.dart';
import 'package:workout_logger/models/goal.dart';

void main() {
  group('Goal', () {
    test('creates goal with required fields', () {
      final goal = Goal(
        title: 'Weekly Workout Goal',
        type: GoalType.workouts,
        targetValue: 5,
        period: GoalPeriod.weekly,
        startDate: DateTime(2024, 1, 1),
      );

      expect(goal.title, 'Weekly Workout Goal');
      expect(goal.type, GoalType.workouts);
      expect(goal.targetValue, 5);
      expect(goal.currentValue, 0);
      expect(goal.period, GoalPeriod.weekly);
      expect(goal.isCompleted, false);
    });

    test('calculates progress correctly', () {
      final goal = Goal(
        title: 'Test Goal',
        type: GoalType.workouts,
        targetValue: 10,
        currentValue: 5,
        period: GoalPeriod.weekly,
        startDate: DateTime.now(),
      );

      expect(goal.progress, 0.5);
    });

    test('progress is clamped to 1.0 when exceeding target', () {
      final goal = Goal(
        title: 'Test Goal',
        type: GoalType.workouts,
        targetValue: 10,
        currentValue: 15,
        period: GoalPeriod.weekly,
        startDate: DateTime.now(),
      );

      expect(goal.progress, 1.0);
    });

    test('progress is 0 when target is 0', () {
      final goal = Goal(
        title: 'Test Goal',
        type: GoalType.workouts,
        targetValue: 0,
        currentValue: 5,
        period: GoalPeriod.weekly,
        startDate: DateTime.now(),
      );

      expect(goal.progress, 0.0);
    });

    test('isExpired returns true for past end date', () {
      final goal = Goal(
        title: 'Test Goal',
        type: GoalType.workouts,
        targetValue: 5,
        period: GoalPeriod.custom,
        startDate: DateTime(2020, 1, 1),
        endDate: DateTime(2020, 1, 31),
      );

      expect(goal.isExpired, true);
    });

    test('isExpired returns false when no end date', () {
      final goal = Goal(
        title: 'Test Goal',
        type: GoalType.workouts,
        targetValue: 5,
        period: GoalPeriod.weekly,
        startDate: DateTime.now(),
      );

      expect(goal.isExpired, false);
    });

    test('isExpired returns false for future end date', () {
      final goal = Goal(
        title: 'Test Goal',
        type: GoalType.workouts,
        targetValue: 5,
        period: GoalPeriod.custom,
        startDate: DateTime.now(),
        endDate: DateTime.now().add(const Duration(days: 30)),
      );

      expect(goal.isExpired, false);
    });

    test('toMap converts goal to map correctly', () {
      final startDate = DateTime(2024, 1, 1);
      final endDate = DateTime(2024, 1, 31);
      final goal = Goal(
        title: 'Test Goal',
        type: GoalType.calories,
        targetValue: 2000,
        currentValue: 1000,
        period: GoalPeriod.daily,
        startDate: startDate,
        endDate: endDate,
        isCompleted: false,
      );

      final map = goal.toMap();

      expect(map['title'], 'Test Goal');
      expect(map['type'], 'calories');
      expect(map['targetValue'], 2000);
      expect(map['currentValue'], 1000);
      expect(map['period'], 'daily');
      expect(map['startDate'], startDate.toIso8601String());
      expect(map['endDate'], endDate.toIso8601String());
      expect(map['isCompleted'], 0);
    });

    test('fromMap creates goal from map correctly', () {
      final startDate = DateTime(2024, 1, 1);
      final endDate = DateTime(2024, 1, 31);
      final createdAt = DateTime(2024, 1, 1, 10, 0);
      final map = {
        'id': 1,
        'title': 'Test Goal',
        'type': 'duration',
        'targetValue': 60,
        'currentValue': 30,
        'period': 'monthly',
        'startDate': startDate.toIso8601String(),
        'endDate': endDate.toIso8601String(),
        'isCompleted': 1,
        'createdAt': createdAt.toIso8601String(),
      };

      final goal = Goal.fromMap(map);

      expect(goal.id, 1);
      expect(goal.title, 'Test Goal');
      expect(goal.type, GoalType.duration);
      expect(goal.targetValue, 60);
      expect(goal.currentValue, 30);
      expect(goal.period, GoalPeriod.monthly);
      expect(goal.isCompleted, true);
    });

    test('copyWith creates new goal with updated values', () {
      final goal = Goal(
        title: 'Original Goal',
        type: GoalType.workouts,
        targetValue: 5,
        currentValue: 2,
        period: GoalPeriod.weekly,
        startDate: DateTime.now(),
      );

      final updatedGoal = goal.copyWith(
        title: 'Updated Goal',
        currentValue: 4,
      );

      expect(updatedGoal.title, 'Updated Goal');
      expect(updatedGoal.currentValue, 4);
      expect(updatedGoal.targetValue, 5); // unchanged
      expect(updatedGoal.type, GoalType.workouts); // unchanged
    });

    test('copyWith with isCompleted true', () {
      final goal = Goal(
        title: 'Test Goal',
        type: GoalType.workouts,
        targetValue: 5,
        currentValue: 5,
        period: GoalPeriod.weekly,
        startDate: DateTime.now(),
      );

      final completed = goal.copyWith(isCompleted: true);

      expect(completed.isCompleted, true);
    });

    test('progressText returns formatted string', () {
      final goal = Goal(
        title: 'Test Goal',
        type: GoalType.workouts,
        targetValue: 10,
        currentValue: 7,
        period: GoalPeriod.weekly,
        startDate: DateTime.now(),
      );

      expect(goal.progressText, '7 / 10');
    });

    test('unitLabel returns correct unit for each type', () {
      final workoutsGoal = Goal(
        title: 'Test',
        type: GoalType.workouts,
        targetValue: 5,
        period: GoalPeriod.weekly,
        startDate: DateTime.now(),
      );
      expect(workoutsGoal.unitLabel, 'workouts');

      final durationGoal = Goal(
        title: 'Test',
        type: GoalType.duration,
        targetValue: 60,
        period: GoalPeriod.weekly,
        startDate: DateTime.now(),
      );
      expect(durationGoal.unitLabel, 'minutes');

      final caloriesGoal = Goal(
        title: 'Test',
        type: GoalType.calories,
        targetValue: 500,
        period: GoalPeriod.weekly,
        startDate: DateTime.now(),
      );
      expect(caloriesGoal.unitLabel, 'kcal');

      final streakGoal = Goal(
        title: 'Test',
        type: GoalType.streak,
        targetValue: 7,
        period: GoalPeriod.weekly,
        startDate: DateTime.now(),
      );
      expect(streakGoal.unitLabel, 'days');
    });
  });

  group('GoalType', () {
    test('displayName returns correct values', () {
      expect(GoalType.workouts.displayName, 'Workouts');
      expect(GoalType.duration.displayName, 'Duration');
      expect(GoalType.calories.displayName, 'Calories');
      expect(GoalType.streak.displayName, 'Streak');
    });

    test('unit returns correct values', () {
      expect(GoalType.workouts.unit, 'workouts');
      expect(GoalType.duration.unit, 'min');
      expect(GoalType.calories.unit, 'kcal');
      expect(GoalType.streak.unit, 'days');
    });
  });

  group('GoalPeriod', () {
    test('displayName returns correct values', () {
      expect(GoalPeriod.daily.displayName, 'Daily');
      expect(GoalPeriod.weekly.displayName, 'Weekly');
      expect(GoalPeriod.monthly.displayName, 'Monthly');
      expect(GoalPeriod.custom.displayName, 'Custom');
    });
  });
}
