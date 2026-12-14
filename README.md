# Workout & Health Logger (Flutter)

A cross-platform mobile application built with Flutter and Firebase for logging workouts, tracking fitness goals, viewing progress analytics, and integrating health alerts and location mapping.

## Architecture & Features (`lib/`)
- **State Management (`lib/providers/`):** Reactive state management using `provider` across `AuthProvider`, `GoalProvider`, `WorkoutProvider`, and `ThemeProvider`.
- **Cloud & Local Persistence (`lib/services/`):** Firebase integration (`firebase_options.dart`, `firebase.json`) with dedicated service layers (`auth_service.dart`, `goal_db_service.dart`, `workout_db_service.dart`, `alert_service.dart`, `symptom_service.dart`).
- **Core Screens (`lib/screens/`, `lib/pages/`):**
  - Workout logging & history: `add_edit_workout_screen.dart`, `workout_detail_screen.dart`, `history_screen.dart`, `stats_screen.dart`, `goals_screen.dart`
  - Role & health workflows: `AdminDashboardScreen.dart`, `Doctor_dashboard.dart`, `AppointmentsScreen.dart`, `PatientListScreen.dart`, `symptoms_reporting_screen.dart`, `community_health_alerts_screen.dart`
  - Location & media: `map_page.dart` (`google_maps_flutter`), `image_picker`, and `flutter_local_notifications`.
- **Domain Models & Repositories (`lib/models/`, `lib/repositories/`):** Clean separation of data models and repository abstractions.

## Repository Structure
``text
├── lib/
│   ├── main.dart
│   ├── firebase_options.dart
│   ├── models/
│   ├── providers/
│   ├── repositories/
│   ├── routes/
│   ├── screens/
│   ├── pages/
│   ├── services/
│   ├── themes/
│   ├── utils/
│   └── widgets/
├── assets/images/
├── test/
├── pubspec.yaml
└── firebase.json
``

## Tech Stack
- Flutter / Dart (SDK `^3.5.0`), Firebase, `provider`, `google_maps_flutter`, `flutter_local_notifications`, `image_picker`