/// Unit Tests for Validators
///
/// Tests all validation functions

import 'package:flutter_test/flutter_test.dart';
import 'package:workout_logger/utils/validators.dart';

void main() {
  group('Email Validation', () {
    test('Valid email passes', () {
      expect(Validators.validateEmail('test@example.com'), isNull);
      expect(Validators.validateEmail('user.name@domain.co.uk'), isNull);
    });

    test('Empty email fails', () {
      expect(Validators.validateEmail(''), isNotNull);
      expect(Validators.validateEmail(null), isNotNull);
    });

    test('Invalid email format fails', () {
      expect(Validators.validateEmail('invalid'), isNotNull);
      expect(Validators.validateEmail('no@domain'), isNotNull);
      expect(Validators.validateEmail('@nodomain.com'), isNotNull);
    });
  });

  group('Password Validation', () {
    test('Valid password passes', () {
      expect(Validators.validatePassword('123456'), isNull);
      expect(Validators.validatePassword('password123'), isNull);
    });

    test('Empty password fails', () {
      expect(Validators.validatePassword(''), isNotNull);
      expect(Validators.validatePassword(null), isNotNull);
    });

    test('Short password fails', () {
      expect(Validators.validatePassword('12345'), isNotNull);
      expect(Validators.validatePassword('abc'), isNotNull);
    });
  });

  group('Required Field Validation', () {
    test('Non-empty value passes', () {
      expect(Validators.validateRequired('value'), isNull);
      expect(Validators.validateRequired('  trimmed  '), isNull);
    });

    test('Empty value fails', () {
      expect(Validators.validateRequired(''), isNotNull);
      expect(Validators.validateRequired('   '), isNotNull);
      expect(Validators.validateRequired(null), isNotNull);
    });
  });

  group('Workout Title Validation', () {
    test('Valid title passes', () {
      expect(Validators.validateWorkoutTitle('Morning Run'), isNull);
      expect(Validators.validateWorkoutTitle('HIIT'), isNull);
    });

    test('Short title fails', () {
      expect(Validators.validateWorkoutTitle('AB'), isNotNull);
      expect(Validators.validateWorkoutTitle('  A  '), isNotNull);
    });

    test('Empty title fails', () {
      expect(Validators.validateWorkoutTitle(''), isNotNull);
    });
  });

  group('Duration Validation', () {
    test('Valid duration passes', () {
      expect(Validators.validateDuration('30'), isNull);
      expect(Validators.validateDuration('1'), isNull);
      expect(Validators.validateDuration('480'), isNull);
    });

    test('Empty duration fails', () {
      expect(Validators.validateDuration(''), isNotNull);
    });

    test('Non-numeric duration fails', () {
      expect(Validators.validateDuration('abc'), isNotNull);
    });

    test('Out of range duration fails', () {
      expect(Validators.validateDuration('0'), isNotNull);
      expect(Validators.validateDuration('500'), isNotNull);
    });
  });

  group('Calories Validation', () {
    test('Valid calories passes', () {
      expect(Validators.validateCalories('200'), isNull);
      expect(Validators.validateCalories('0'), isNull);
    });

    test('Empty calories passes (optional)', () {
      expect(Validators.validateCalories(''), isNull);
      expect(Validators.validateCalories(null), isNull);
    });

    test('Negative calories fails', () {
      expect(Validators.validateCalories('-100'), isNotNull);
    });

    test('Excessive calories fails', () {
      expect(Validators.validateCalories('6000'), isNotNull);
    });
  });
}
