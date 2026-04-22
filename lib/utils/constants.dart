/// Application-wide constants
///
/// Contains all hardcoded values used throughout the app to maintain consistency
/// and enable easy modifications

class AppConstants {
  // Private constructor to prevent instantiation
  AppConstants._();

  // App Info
  static const String appName = 'Workout Logger';
  static const String appVersion = '1.0.0';

  // API Configuration (for REST API integration)
  static const String baseUrl = 'https://api.example.com/v1';
  static const int connectionTimeout = 30000; // milliseconds
  static const int receiveTimeout = 30000;

  // Database Configuration
  static const String databaseName = 'workouts.db';
  static const int databaseVersion = 1;

  // Workout Types
  static const List<String> workoutTypes = [
    'Cardio',
    'Strength',
    'Flexibility',
    'Balance',
    'HIIT',
    'Yoga',
    'Swimming',
    'Cycling',
    'Running',
    'Walking',
    'Other',
  ];

  // Validation Constants
  static const int minTitleLength = 3;
  static const int maxTitleLength = 100;
  static const int minDuration = 1;
  static const int maxDuration = 480; // 8 hours
  static const int maxCalories = 5000;
  static const int maxNotesLength = 500;

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;
  static const double cardElevation = 2.0;

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 350);
  static const Duration longAnimation = Duration(milliseconds: 500);

  // Date Formats
  static const String dateFormat = 'MMM dd, yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'MMM dd, yyyy HH:mm';
}

/// String constants for UI text
class AppStrings {
  AppStrings._();

  // General
  static const String loading = 'Loading...';
  static const String error = 'Error';
  static const String success = 'Success';
  static const String cancel = 'Cancel';
  static const String save = 'Save';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String confirm = 'Confirm';
  static const String ok = 'OK';
  static const String yes = 'Yes';
  static const String no = 'No';

  // Auth
  static const String login = 'Login';
  static const String logout = 'Logout';
  static const String register = 'Register';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm Password';
  static const String forgotPassword = 'Forgot Password?';
  static const String noAccount = "Don't have an account?";
  static const String hasAccount = 'Already have an account?';

  // Workout
  static const String workouts = 'Workouts';
  static const String addWorkout = 'Add Workout';
  static const String editWorkout = 'Edit Workout';
  static const String workoutTitle = 'Workout Title';
  static const String workoutType = 'Workout Type';
  static const String duration = 'Duration';
  static const String durationMinutes = 'Duration (minutes)';
  static const String calories = 'Calories Burned';
  static const String date = 'Date';
  static const String notes = 'Notes';
  static const String noWorkouts = 'No workouts yet';
  static const String addFirstWorkout =
      'Tap the + button to log your first workout.';

  // Stats
  static const String statistics = 'Statistics';
  static const String todayWorkouts = 'Today\'s Workouts';
  static const String totalDuration = 'Total Duration';
  static const String totalCalories = 'Total Calories';
  static const String weeklyStats = 'Weekly Stats';

  // Validation Messages
  static const String fieldRequired = 'This field is required';
  static const String invalidEmail = 'Please enter a valid email';
  static const String passwordTooShort =
      'Password must be at least 6 characters';
  static const String passwordsDoNotMatch = 'Passwords do not match';
  static const String titleTooShort = 'Title must be at least 3 characters';
  static const String invalidDuration = 'Please enter a valid duration';
  static const String invalidCalories = 'Please enter valid calories';

  // Error Messages
  static const String networkError =
      'Network error. Please check your connection.';
  static const String unknownError = 'An unknown error occurred';
  static const String sessionExpired = 'Session expired. Please login again.';
  static const String deleteConfirmation =
      'Are you sure you want to delete this?';
}

/// Asset paths
class AppAssets {
  AppAssets._();

  // Images
  static const String logo = 'assets/images/logo.png';
  static const String placeholder = 'assets/images/placeholder.png';
  static const String emptyState = 'assets/images/empty_state.png';

  // Icons
  static const String iconWorkout = 'assets/icons/workout.png';
  static const String iconStats = 'assets/icons/stats.png';
}
