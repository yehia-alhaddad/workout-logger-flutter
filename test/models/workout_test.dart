/// Unit Tests for Workout Model
///
/// Tests model serialization, deserialization, and data integrity

import 'package:flutter_test/flutter_test.dart';
import 'package:workout_logger/models/workout.dart';

void main() {
  group('Workout Model Tests', () {
    test('Create workout with required fields', () {
      final workout = Workout(
        title: 'Morning Run',
        type: 'Cardio',
        durationMinutes: 30,
        date: DateTime(2024, 1, 15),
      );

      expect(workout.title, 'Morning Run');
      expect(workout.type, 'Cardio');
      expect(workout.durationMinutes, 30);
      expect(workout.date, DateTime(2024, 1, 15));
      expect(workout.id, isNull);
      expect(workout.calories, isNull);
      expect(workout.notes, isNull);
    });

    test('Create workout with all fields', () {
      final workout = Workout(
        id: 1,
        title: 'Weight Training',
        type: 'Strength',
        durationMinutes: 45,
        date: DateTime(2024, 1, 15, 10, 30),
        calories: 300,
        notes: 'Focused on upper body',
        imagePath: '/images/workout1.jpg',
      );

      expect(workout.id, 1);
      expect(workout.title, 'Weight Training');
      expect(workout.type, 'Strength');
      expect(workout.durationMinutes, 45);
      expect(workout.calories, 300);
      expect(workout.notes, 'Focused on upper body');
      expect(workout.imagePath, '/images/workout1.jpg');
    });

    test('Serialize workout to map', () {
      final workout = Workout(
        id: 1,
        title: 'HIIT Session',
        type: 'HIIT',
        durationMinutes: 20,
        date: DateTime(2024, 1, 15),
        calories: 250,
      );

      final map = workout.toMap();

      expect(map['id'], 1);
      expect(map['title'], 'HIIT Session');
      expect(map['type'], 'HIIT');
      expect(map['durationMinutes'], 20);
      expect(map['date'], '2024-01-15T00:00:00.000');
      expect(map['calories'], 250);
    });

    test('Deserialize workout from map', () {
      final map = {
        'id': 2,
        'title': 'Yoga Flow',
        'type': 'Yoga',
        'durationMinutes': 60,
        'date': '2024-01-16T08:00:00.000',
        'calories': 150,
        'notes': 'Relaxing session',
        'imagePath': null,
      };

      final workout = Workout.fromMap(map);

      expect(workout.id, 2);
      expect(workout.title, 'Yoga Flow');
      expect(workout.type, 'Yoga');
      expect(workout.durationMinutes, 60);
      expect(workout.date, DateTime(2024, 1, 16, 8, 0));
      expect(workout.calories, 150);
      expect(workout.notes, 'Relaxing session');
      expect(workout.imagePath, isNull);
    });

    test('Serialize and deserialize roundtrip', () {
      final original = Workout(
        id: 5,
        title: 'Swimming',
        type: 'Swimming',
        durationMinutes: 40,
        date: DateTime(2024, 1, 17, 18, 30),
        calories: 400,
        notes: 'Pool workout',
      );

      final map = original.toMap();
      final restored = Workout.fromMap(map);

      expect(restored.id, original.id);
      expect(restored.title, original.title);
      expect(restored.type, original.type);
      expect(restored.durationMinutes, original.durationMinutes);
      expect(restored.calories, original.calories);
      expect(restored.notes, original.notes);
    });
  });
}
