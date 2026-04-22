import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';
import 'screens/home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'screens/sign_up_screen.dart';
import 'screens/user_home_screen.dart';
import 'screens/doctor_dashboard.dart';
import 'screens/PatientListScreen.dart';
import 'screens/AdminDashboardScreen.dart';
import 'screens/UserManagementScreen.dart';
import 'screens/SystemHealthAlertsScreen.dart';
import 'screens/AppointmentsScreen.dart';
import 'screens/UserProfileScreen.dart';
import 'pages/map_page.dart';
import 'dart:io' show Platform;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Only initialize Firebase on supported platforms
  if (Platform.isAndroid || Platform.isIOS) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    // Enable Firestore persistence for offline data caching, if needed
    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: true,
    );
  }

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Community Health Tracker',
      theme: ThemeData(
        primarySwatch: Colors.lightBlue,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(),
        '/signIn': (context) => SignInScreen(),
        '/signUp': (context) => SignUpScreen(),
        '/userHome': (context) => UserHomeScreen(),
        '/profile': (context) => UserProfileScreen(),

        // Doctor Routes
        '/doctorDashboard': (context) => DoctorDashboardScreen(),
        '/patientList': (context) => PatientListScreen(),
        '/appointments': (context) => AppointmentsScreen(),

        // Admin Routes
        '/adminDashboard': (context) => AdminDashboardScreen(),
        '/manageUsers': (context) => ManageUsersScreen(),
        '/systemHealthAlerts': (context) => SystemHealthScreen(),

        // Map Page
        '/map': (context) => MapPage(),
      },
    );
  }
}
