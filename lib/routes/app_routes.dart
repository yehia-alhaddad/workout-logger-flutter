/// Application route configuration
///
/// Centralizes all navigation routes and provides type-safe navigation helpers

import 'package:flutter/material.dart';
import '../screens/login_screen.dart';
import '../screens/register_screen.dart';
import '../screens/main_shell.dart';
import '../screens/add_edit_workout_screen.dart';
import '../screens/stats_screen.dart';
import '../screens/workout_detail_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/history_screen.dart';
import '../models/workout.dart';

/// Route name constants to avoid hardcoded strings
class AppRoutes {
  // Private constructor to prevent instantiation
  AppRoutes._();

  // Route names
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String addWorkout = '/add-workout';
  static const String editWorkout = '/edit-workout';
  static const String workoutDetail = '/workout-detail';
  static const String stats = '/stats';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String history = '/history';

  /// Initial route when app starts
  static const String initialRoute = login;

  /// Route generator for named routes with arguments
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return _buildPageRoute(
          const LoginScreen(),
          settings,
        );

      case register:
        return _buildPageRoute(
          const RegisterScreen(),
          settings,
          slideUp: true,
        );

      case home:
        return _buildPageRoute(
          const MainShell(),
          settings,
          fadeIn: true,
        );

      case addWorkout:
        return _buildPageRoute(
          const AddEditWorkoutScreen(),
          settings,
          slideUp: true,
        );

      case editWorkout:
        final args = settings.arguments as Map<String, dynamic>?;
        final workout = args?['workout'] as Workout?;
        return _buildPageRoute(
          AddEditWorkoutScreen(existingWorkout: workout),
          settings,
          slideUp: true,
        );

      case workoutDetail:
        final args = settings.arguments as Map<String, dynamic>;
        return _buildPageRoute(
          WorkoutDetailScreen(workout: args['workout'] as Workout),
          settings,
        );

      case stats:
        return _buildPageRoute(
          const StatsScreen(),
          settings,
        );

      case profile:
        return _buildPageRoute(
          const ProfileScreen(),
          settings,
        );

      case AppRoutes.settings:
        return _buildPageRoute(
          const SettingsScreen(),
          settings,
        );

      case history:
        return _buildPageRoute(
          const HistoryScreen(),
          settings,
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64),
                  const SizedBox(height: 16),
                  Text('Route not found: ${settings.name}'),
                ],
              ),
            ),
          ),
        );
    }
  }

  /// Build animated page route
  static PageRoute<T> _buildPageRoute<T>(
    Widget page,
    RouteSettings settings, {
    bool slideUp = false,
    bool fadeIn = false,
  }) {
    if (slideUp) {
      return PageRouteBuilder<T>(
        settings: settings,
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            )),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 350),
      );
    }

    if (fadeIn) {
      return PageRouteBuilder<T>(
        settings: settings,
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      );
    }

    return MaterialPageRoute<T>(
      builder: (_) => page,
      settings: settings,
    );
  }

  /// Static route map for simple navigation
  static Map<String, WidgetBuilder> get routes => {
        login: (context) => const LoginScreen(),
        register: (context) => const RegisterScreen(),
        home: (context) => const MainShell(),
        addWorkout: (context) => const AddEditWorkoutScreen(),
        stats: (context) => const StatsScreen(),
        profile: (context) => const ProfileScreen(),
        settings: (context) => const SettingsScreen(),
        history: (context) => const HistoryScreen(),
      };
}

/// Navigation helper extension for BuildContext
extension NavigationExtension on BuildContext {
  /// Navigate to a named route
  Future<T?> navigateTo<T>(String routeName, {Object? arguments}) {
    return Navigator.pushNamed<T>(this, routeName, arguments: arguments);
  }

  /// Navigate and replace current route
  Future<T?> navigateAndReplace<T>(String routeName, {Object? arguments}) {
    return Navigator.pushReplacementNamed<T, dynamic>(
      this,
      routeName,
      arguments: arguments,
    );
  }

  /// Navigate and clear all previous routes
  Future<T?> navigateAndClearStack<T>(String routeName, {Object? arguments}) {
    return Navigator.pushNamedAndRemoveUntil<T>(
      this,
      routeName,
      (route) => false,
      arguments: arguments,
    );
  }

  /// Pop current route
  void goBack<T>([T? result]) {
    Navigator.pop<T>(this, result);
  }
}
