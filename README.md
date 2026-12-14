# Workout & Health Logger (Flutter)

A cross-platform Flutter mobile application backed by Firebase, featuring workout & goal tracking, statistics, local notifications, image picking, and Google Maps integration.

## Implemented Modules (`lib/`)
- **State Management (`lib/providers/`):** `AuthProvider`, `GoalProvider`, `WorkoutProvider`, `ThemeProvider` (via `provider`)
- **Database & Services (`lib/services/`):** `auth_service.dart`, `goal_db_service.dart`, `workout_db_service.dart`, `alert_service.dart`, `symptom_service.dart`
- **Screens (`lib/screens/`, `lib/pages/`):** Workout CRUD (`add_edit_workout_screen.dart`, `workout_detail_screen.dart`), `goals_screen.dart`, `history_screen.dart`, `stats_screen.dart`, `map_page.dart`, role dashboards (`AdminDashboardScreen.dart`, `Doctor_dashboard.dart`, `AppointmentsScreen.dart`), and authentication flows
- **Models & Repositories (`lib/models/`, `lib/repositories/`):** Structured data models and repository abstractions for workouts, goals, users, alerts, and symptoms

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
│   └── widgets/
├── assets/images/
├── test/
├── pubspec.yaml
└── firebase.json
``

## Tech Stack
- Flutter / Dart (SDK `^3.5.0`), Firebase, `provider`, `google_maps_flutter`, `flutter_local_notifications`, `image_picker`
