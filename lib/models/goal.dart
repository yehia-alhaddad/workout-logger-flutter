/// Goal Model
///
/// Represents a fitness goal that users can set and track

import 'package:flutter/material.dart';

class Goal {
  final int? id;
  final String title;
  final GoalType type;
  final int targetValue;
  final int currentValue;
  final GoalPeriod period;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isCompleted;
  final DateTime createdAt;

  Goal({
    this.id,
    required this.title,
    required this.type,
    required this.targetValue,
    this.currentValue = 0,
    required this.period,
    required this.startDate,
    this.endDate,
    this.isCompleted = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  double get progress =>
      targetValue > 0 ? (currentValue / targetValue).clamp(0.0, 1.0) : 0.0;

  bool get isExpired {
    if (endDate == null) return false;
    return DateTime.now().isAfter(endDate!);
  }

  String get progressText => '${currentValue} / ${targetValue}';

  String get unitLabel {
    switch (type) {
      case GoalType.workouts:
        return 'workouts';
      case GoalType.duration:
        return 'minutes';
      case GoalType.calories:
        return 'kcal';
      case GoalType.streak:
        return 'days';
    }
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'type': type.name,
      'targetValue': targetValue,
      'currentValue': currentValue,
      'period': period.name,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'isCompleted': isCompleted ? 1 : 0,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Goal.fromMap(Map<String, dynamic> map) {
    return Goal(
      id: map['id'] as int?,
      title: map['title'] as String,
      type: GoalType.values.firstWhere(
        (e) => e.name == map['type'],
        orElse: () => GoalType.workouts,
      ),
      targetValue: map['targetValue'] as int,
      currentValue: map['currentValue'] as int? ?? 0,
      period: GoalPeriod.values.firstWhere(
        (e) => e.name == map['period'],
        orElse: () => GoalPeriod.weekly,
      ),
      startDate: DateTime.parse(map['startDate'] as String),
      endDate: map['endDate'] != null
          ? DateTime.parse(map['endDate'] as String)
          : null,
      isCompleted: (map['isCompleted'] as int? ?? 0) == 1,
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'] as String)
          : DateTime.now(),
    );
  }

  Goal copyWith({
    int? id,
    String? title,
    GoalType? type,
    int? targetValue,
    int? currentValue,
    GoalPeriod? period,
    DateTime? startDate,
    DateTime? endDate,
    bool? isCompleted,
    DateTime? createdAt,
  }) {
    return Goal(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      targetValue: targetValue ?? this.targetValue,
      currentValue: currentValue ?? this.currentValue,
      period: period ?? this.period,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

enum GoalType {
  workouts,
  duration,
  calories,
  streak,
}

enum GoalPeriod {
  daily,
  weekly,
  monthly,
  custom,
}

extension GoalTypeExtension on GoalType {
  String get displayName {
    switch (this) {
      case GoalType.workouts:
        return 'Workouts';
      case GoalType.duration:
        return 'Duration';
      case GoalType.calories:
        return 'Calories';
      case GoalType.streak:
        return 'Streak';
    }
  }

  IconData get icon {
    switch (this) {
      case GoalType.workouts:
        return Icons.fitness_center;
      case GoalType.duration:
        return Icons.timer_outlined;
      case GoalType.calories:
        return Icons.local_fire_department;
      case GoalType.streak:
        return Icons.whatshot;
    }
  }

  String get unit {
    switch (this) {
      case GoalType.workouts:
        return 'workouts';
      case GoalType.duration:
        return 'min';
      case GoalType.calories:
        return 'kcal';
      case GoalType.streak:
        return 'days';
    }
  }
}

extension GoalPeriodExtension on GoalPeriod {
  String get displayName {
    switch (this) {
      case GoalPeriod.daily:
        return 'Daily';
      case GoalPeriod.weekly:
        return 'Weekly';
      case GoalPeriod.monthly:
        return 'Monthly';
      case GoalPeriod.custom:
        return 'Custom';
    }
  }
}
