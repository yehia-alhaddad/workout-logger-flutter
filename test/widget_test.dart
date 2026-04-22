/// Widget Tests for Workout Logger App
///
/// Contains smoke tests and basic widget tests to verify app functionality

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:workout_logger/main.dart';
import 'package:workout_logger/providers/theme_provider.dart';
import 'package:workout_logger/providers/auth_provider.dart';
import 'package:workout_logger/screens/login_screen.dart';
import 'package:workout_logger/themes/app_theme.dart';

void main() {
  group('App Smoke Tests', () {
    testWidgets('App builds successfully', (WidgetTester tester) async {
      // Create test providers
      final themeProvider = ThemeProvider();

      // Build app with providers
      await tester.pumpWidget(
        WorkoutApp(themeProvider: themeProvider),
      );

      // Allow async operations to complete
      await tester.pumpAndSettle();

      // Verify app builds without errors
      expect(find.byType(MaterialApp), findsOneWidget);
    });

    testWidgets('Login screen shows app title', (WidgetTester tester) async {
      // Build login screen in isolation
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.buildLightTheme(),
          home: MultiProvider(
            providers: [
              ChangeNotifierProvider(create: (_) => AuthProvider()),
            ],
            child: const LoginScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Verify app name is displayed
      expect(find.text('Workout Logger'), findsOneWidget);
    });

    testWidgets('Login screen has email and password fields',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.buildLightTheme(),
          home: MultiProvider(
            providers: [
              ChangeNotifierProvider(create: (_) => AuthProvider()),
            ],
            child: const LoginScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Verify form fields exist
      expect(find.byType(TextFormField), findsAtLeast(2));
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
    });

    testWidgets('Login button exists and is tappable',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.buildLightTheme(),
          home: MultiProvider(
            providers: [
              ChangeNotifierProvider(create: (_) => AuthProvider()),
            ],
            child: const LoginScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Find and verify login button
      final loginButton = find.widgetWithText(FilledButton, 'Login');
      expect(loginButton, findsOneWidget);
    });
  });

  group('Theme Tests', () {
    testWidgets('Light theme applies correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.buildLightTheme(),
          home: const Scaffold(body: Text('Test')),
        ),
      );

      final MaterialApp app = tester.widget(find.byType(MaterialApp));
      expect(app.theme?.brightness, Brightness.light);
    });

    testWidgets('Dark theme applies correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.buildDarkTheme(),
          home: const Scaffold(body: Text('Test')),
        ),
      );

      final MaterialApp app = tester.widget(find.byType(MaterialApp));
      expect(app.theme?.brightness, Brightness.dark);
    });
  });
}
