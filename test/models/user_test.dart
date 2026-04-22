/// Unit Tests for User Model
///
/// Tests model serialization and deserialization

import 'package:flutter_test/flutter_test.dart';
import 'package:workout_logger/models/user.dart';

void main() {
  group('User Model Tests', () {
    test('Create user with required fields', () {
      final user = User(
        id: 'user_123',
        name: 'John Doe',
        email: 'john@example.com',
        createdAt: DateTime(2024, 1, 1),
      );

      expect(user.id, 'user_123');
      expect(user.name, 'John Doe');
      expect(user.email, 'john@example.com');
      expect(user.photoUrl, isNull);
      expect(user.lastLoginAt, isNull);
    });

    test('Create user with all fields', () {
      final user = User(
        id: 'user_456',
        name: 'Jane Smith',
        email: 'jane@example.com',
        photoUrl: 'https://example.com/photo.jpg',
        createdAt: DateTime(2024, 1, 1),
        lastLoginAt: DateTime(2024, 1, 15),
      );

      expect(user.photoUrl, 'https://example.com/photo.jpg');
      expect(user.lastLoginAt, DateTime(2024, 1, 15));
    });

    test('Serialize user to JSON', () {
      final user = User(
        id: 'user_789',
        name: 'Test User',
        email: 'test@example.com',
        createdAt: DateTime(2024, 1, 1),
      );

      final json = user.toJson();

      expect(json['id'], 'user_789');
      expect(json['name'], 'Test User');
      expect(json['email'], 'test@example.com');
      expect(json['createdAt'], '2024-01-01T00:00:00.000');
    });

    test('Deserialize user from JSON', () {
      final json = {
        'id': 'user_abc',
        'name': 'From JSON',
        'email': 'json@example.com',
        'photoUrl': null,
        'createdAt': '2024-02-01T12:00:00.000',
        'lastLoginAt': null,
      };

      final user = User.fromJson(json);

      expect(user.id, 'user_abc');
      expect(user.name, 'From JSON');
      expect(user.email, 'json@example.com');
      expect(user.createdAt, DateTime(2024, 2, 1, 12, 0));
    });

    test('CopyWith creates modified copy', () {
      final original = User(
        id: 'user_copy',
        name: 'Original Name',
        email: 'original@example.com',
        createdAt: DateTime(2024, 1, 1),
      );

      final modified = original.copyWith(name: 'New Name');

      expect(modified.id, original.id);
      expect(modified.name, 'New Name');
      expect(modified.email, original.email);
    });

    test('User equality based on id', () {
      final user1 = User(
        id: 'same_id',
        name: 'User One',
        email: 'one@example.com',
        createdAt: DateTime(2024, 1, 1),
      );

      final user2 = User(
        id: 'same_id',
        name: 'User Two',
        email: 'two@example.com',
        createdAt: DateTime(2024, 2, 1),
      );

      expect(user1, equals(user2));
      expect(user1.hashCode, equals(user2.hashCode));
    });
  });
}
