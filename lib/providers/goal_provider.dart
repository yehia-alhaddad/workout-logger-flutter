import 'package:flutter/foundation.dart';
import '../models/goal.dart';
import '../models/workout.dart';
import '../services/db/goal_db_service.dart';
import 'workout_provider.dart';

class GoalProvider extends ChangeNotifier {
  final GoalDbService _db = GoalDbService();
  List<Goal> _goals = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Goal> get goals => _goals;
  List<Goal> get activeGoals =>
      _goals.where((g) => !g.isCompleted && !g.isExpired).toList();
  List<Goal> get completedGoals => _goals.where((g) => g.isCompleted).toList();
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadGoals() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _goals = await _db.getAllGoals();
    } catch (e) {
      _errorMessage = 'Failed to load goals: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addGoal(Goal goal) async {
    try {
      await _db.insertGoal(goal);
      await loadGoals();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to add goal: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateGoal(Goal goal) async {
    try {
      await _db.updateGoal(goal);
      await loadGoals();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to update goal: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteGoal(int id) async {
    try {
      await _db.deleteGoal(id);
      await loadGoals();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to delete goal: $e';
      notifyListeners();
      return false;
    }
  }

  Future<void> updateGoalProgress(Goal goal, int newValue) async {
    final updatedGoal = goal.copyWith(
      currentValue: newValue,
      isCompleted: newValue >= goal.targetValue,
    );
    await updateGoal(updatedGoal);
  }

  /// Sync goals with actual workout data
  Future<void> syncWithWorkouts(WorkoutProvider workoutProvider) async {
    for (final goal in activeGoals) {
      int currentValue = 0;

      switch (goal.type) {
        case GoalType.workouts:
          currentValue = _getWorkoutCountForPeriod(goal, workoutProvider);
          break;
        case GoalType.duration:
          currentValue = _getDurationForPeriod(goal, workoutProvider);
          break;
        case GoalType.calories:
          currentValue = _getCaloriesForPeriod(goal, workoutProvider);
          break;
        case GoalType.streak:
          currentValue = workoutProvider.currentStreak;
          break;
      }

      if (currentValue != goal.currentValue) {
        await updateGoalProgress(goal, currentValue);
      }
    }
  }

  int _getWorkoutCountForPeriod(Goal goal, WorkoutProvider provider) {
    final workouts = _getWorkoutsForPeriod(goal, provider);
    return workouts.length;
  }

  int _getDurationForPeriod(Goal goal, WorkoutProvider provider) {
    final workouts = _getWorkoutsForPeriod(goal, provider);
    return workouts.fold<int>(0, (sum, w) => sum + w.durationMinutes);
  }

  int _getCaloriesForPeriod(Goal goal, WorkoutProvider provider) {
    final workouts = _getWorkoutsForPeriod(goal, provider);
    return workouts.fold<int>(0, (sum, w) => sum + (w.calories ?? 0));
  }

  List<Workout> _getWorkoutsForPeriod(Goal goal, WorkoutProvider provider) {
    final now = DateTime.now();
    DateTime start;

    switch (goal.period) {
      case GoalPeriod.daily:
        start = DateTime(now.year, now.month, now.day);
        break;
      case GoalPeriod.weekly:
        start = now.subtract(Duration(days: now.weekday - 1));
        start = DateTime(start.year, start.month, start.day);
        break;
      case GoalPeriod.monthly:
        start = DateTime(now.year, now.month, 1);
        break;
      case GoalPeriod.custom:
        start = goal.startDate;
        break;
    }

    return provider.workouts
        .where((w) =>
            w.date.isAfter(start.subtract(const Duration(days: 1))) &&
            (goal.endDate == null ||
                w.date.isBefore(goal.endDate!.add(const Duration(days: 1)))))
        .toList();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
