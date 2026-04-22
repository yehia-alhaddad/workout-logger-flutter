import 'package:flutter/foundation.dart';
import '../models/workout.dart';
import '../services/db/workout_db_service.dart';

class WorkoutProvider extends ChangeNotifier {
  final WorkoutDbService _db = WorkoutDbService();
  List<Workout> _workouts = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Workout> get workouts => _workouts;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadWorkouts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _workouts = await _db.getAllWorkouts();
      _workouts.sort((a, b) => b.date.compareTo(a.date)); // Most recent first
    } catch (e) {
      _errorMessage = 'Failed to load workouts: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addWorkout(Workout workout) async {
    try {
      await _db.insertWorkout(workout);
      await loadWorkouts();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to add workout: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateWorkout(Workout workout) async {
    try {
      await _db.updateWorkout(workout);
      await loadWorkouts();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to update workout: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteWorkout(int id) async {
    try {
      await _db.deleteWorkout(id);
      await loadWorkouts();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to delete workout: $e';
      notifyListeners();
      return false;
    }
  }

  // ===== Today Stats =====
  List<Workout> get todayWorkouts {
    final today = DateTime.now();
    return _workouts
        .where((w) =>
            w.date.year == today.year &&
            w.date.month == today.month &&
            w.date.day == today.day)
        .toList();
  }

  int get totalDurationToday =>
      todayWorkouts.fold(0, (sum, w) => sum + w.durationMinutes);
  int get totalWorkoutsToday => todayWorkouts.length;
  int get totalCaloriesToday =>
      todayWorkouts.fold(0, (sum, w) => sum + (w.calories ?? 0));

  // ===== This Week Stats =====
  List<Workout> get thisWeekWorkouts {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    final weekStartDate =
        DateTime(weekStart.year, weekStart.month, weekStart.day);
    return _workouts
        .where((w) =>
            w.date.isAfter(weekStartDate.subtract(const Duration(days: 1))))
        .toList();
  }

  int get totalDurationThisWeek =>
      thisWeekWorkouts.fold(0, (sum, w) => sum + w.durationMinutes);
  int get totalWorkoutsThisWeek => thisWeekWorkouts.length;
  int get totalCaloriesThisWeek =>
      thisWeekWorkouts.fold(0, (sum, w) => sum + (w.calories ?? 0));

  // ===== This Month Stats =====
  List<Workout> get thisMonthWorkouts {
    final now = DateTime.now();
    return _workouts
        .where((w) => w.date.year == now.year && w.date.month == now.month)
        .toList();
  }

  int get totalDurationThisMonth =>
      thisMonthWorkouts.fold(0, (sum, w) => sum + w.durationMinutes);
  int get totalWorkoutsThisMonth => thisMonthWorkouts.length;

  // ===== All Time Stats =====
  int get totalWorkouts => _workouts.length;
  int get totalDuration =>
      _workouts.fold(0, (sum, w) => sum + w.durationMinutes);
  int get totalCalories =>
      _workouts.fold(0, (sum, w) => sum + (w.calories ?? 0));

  double get averageDuration {
    if (_workouts.isEmpty) return 0;
    return totalDuration / _workouts.length;
  }

  // ===== Streak Calculation =====
  int get currentStreak {
    if (_workouts.isEmpty) return 0;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Group workouts by date
    final workoutDays = <DateTime>{};
    for (final w in _workouts) {
      workoutDays.add(DateTime(w.date.year, w.date.month, w.date.day));
    }

    // Check if today or yesterday has a workout (start of potential streak)
    if (!workoutDays.contains(today) &&
        !workoutDays.contains(today.subtract(const Duration(days: 1)))) {
      return 0;
    }

    int streak = 0;
    DateTime checkDate = workoutDays.contains(today)
        ? today
        : today.subtract(const Duration(days: 1));

    while (workoutDays.contains(checkDate)) {
      streak++;
      checkDate = checkDate.subtract(const Duration(days: 1));
    }

    return streak;
  }

  int get longestStreak {
    if (_workouts.isEmpty) return 0;

    // Group workouts by date
    final workoutDays = _workouts
        .map((w) => DateTime(w.date.year, w.date.month, w.date.day))
        .toSet()
        .toList()
      ..sort();

    if (workoutDays.isEmpty) return 0;

    int maxStreak = 1;
    int currentStreak = 1;

    for (int i = 1; i < workoutDays.length; i++) {
      final diff = workoutDays[i].difference(workoutDays[i - 1]).inDays;
      if (diff == 1) {
        currentStreak++;
        maxStreak = currentStreak > maxStreak ? currentStreak : maxStreak;
      } else {
        currentStreak = 1;
      }
    }

    return maxStreak;
  }

  // ===== Type Distribution =====
  Map<String, int> get workoutsByType {
    final distribution = <String, int>{};
    for (final w in _workouts) {
      distribution[w.type] = (distribution[w.type] ?? 0) + 1;
    }
    return distribution;
  }

  String get mostCommonType {
    if (_workouts.isEmpty) return 'None';
    final types = workoutsByType;
    return types.entries.reduce((a, b) => a.value > b.value ? a : b).key;
  }

  // ===== Weekly Activity (for charts) =====
  Map<int, int> get weeklyActivityMinutes {
    final activity = <int, int>{};

    // Initialize all days of week
    for (int i = 0; i < 7; i++) {
      activity[i] = 0;
    }

    // Sum up this week's workouts by day of week
    for (final w in thisWeekWorkouts) {
      final dayIndex = w.date.weekday - 1; // 0 = Monday
      activity[dayIndex] = (activity[dayIndex] ?? 0) + w.durationMinutes;
    }

    return activity;
  }

  // ===== Filtering =====
  List<Workout> getWorkoutsForDate(DateTime date) {
    return _workouts
        .where((w) =>
            w.date.year == date.year &&
            w.date.month == date.month &&
            w.date.day == date.day)
        .toList();
  }

  List<Workout> getWorkoutsForMonth(int year, int month) {
    return _workouts
        .where((w) => w.date.year == year && w.date.month == month)
        .toList();
  }

  List<Workout> getWorkoutsByType(String type) {
    return _workouts.where((w) => w.type == type).toList();
  }

  List<Workout> getRecentWorkouts({int limit = 5}) {
    final sorted = List<Workout>.from(_workouts)
      ..sort((a, b) => b.date.compareTo(a.date));
    return sorted.take(limit).toList();
  }

  // ===== Clear Error =====
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
