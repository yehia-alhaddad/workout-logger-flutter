/// Input validation utilities
///
/// Contains all validation logic for forms and user input

import 'constants.dart';

class Validators {
  Validators._();

  /// Validates email format
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.fieldRequired;
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return AppStrings.invalidEmail;
    }

    return null;
  }

  /// Validates password strength
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.fieldRequired;
    }

    if (value.length < 6) {
      return AppStrings.passwordTooShort;
    }

    return null;
  }

  /// Validates password confirmation
  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return AppStrings.fieldRequired;
    }

    if (value != password) {
      return AppStrings.passwordsDoNotMatch;
    }

    return null;
  }

  /// Validates required field
  static String? validateRequired(String? value, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return fieldName != null
          ? '$fieldName is required'
          : AppStrings.fieldRequired;
    }
    return null;
  }

  /// Validates workout title
  static String? validateWorkoutTitle(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.fieldRequired;
    }

    if (value.trim().length < AppConstants.minTitleLength) {
      return AppStrings.titleTooShort;
    }

    if (value.trim().length > AppConstants.maxTitleLength) {
      return 'Title must be less than ${AppConstants.maxTitleLength} characters';
    }

    return null;
  }

  /// Validates workout duration
  static String? validateDuration(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.fieldRequired;
    }

    final duration = int.tryParse(value);
    if (duration == null) {
      return AppStrings.invalidDuration;
    }

    if (duration < AppConstants.minDuration) {
      return 'Duration must be at least ${AppConstants.minDuration} minute';
    }

    if (duration > AppConstants.maxDuration) {
      return 'Duration must be less than ${AppConstants.maxDuration} minutes';
    }

    return null;
  }

  /// Validates calories (optional field)
  static String? validateCalories(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null; // Optional field
    }

    final calories = int.tryParse(value);
    if (calories == null || calories < 0) {
      return AppStrings.invalidCalories;
    }

    if (calories > AppConstants.maxCalories) {
      return 'Calories must be less than ${AppConstants.maxCalories}';
    }

    return null;
  }

  /// Validates notes length
  static String? validateNotes(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Optional field
    }

    if (value.length > AppConstants.maxNotesLength) {
      return 'Notes must be less than ${AppConstants.maxNotesLength} characters';
    }

    return null;
  }

  /// Generic length validator
  static String? validateLength(
    String? value, {
    required int min,
    required int max,
    String? fieldName,
  }) {
    if (value == null || value.isEmpty) {
      return AppStrings.fieldRequired;
    }

    if (value.length < min) {
      return '${fieldName ?? 'Field'} must be at least $min characters';
    }

    if (value.length > max) {
      return '${fieldName ?? 'Field'} must be less than $max characters';
    }

    return null;
  }

  /// Validates numeric input
  static String? validateNumeric(String? value, {String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.fieldRequired;
    }

    if (double.tryParse(value) == null) {
      return '${fieldName ?? 'Field'} must be a number';
    }

    return null;
  }
}
