import 'package:flutter/material.dart';
import 'health_status_screen.dart';
import 'symptoms_reporting_screen.dart';
import 'community_health_alerts_screen.dart';
import 'settings_screen.dart';
import 'UserProfileScreen.dart';

class UserHomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User Home'),
        backgroundColor: Colors.lightBlue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Welcome to Your Health Dashboard',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey[800],
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            _buildNavigationCard(
              context,
              title: 'Health Status',
              subtitle: 'View your latest health data',
              icon: Icons.health_and_safety,
              color: Colors.greenAccent,
              navigateTo: HealthStatusScreen(),
            ),
            _buildNavigationCard(
              context,
              title: 'Report Symptoms',
              subtitle: 'Share your current symptoms',
              icon: Icons.report,
              color: Colors.orangeAccent,
              navigateTo: SymptomsReportingScreen(),
            ),
            _buildNavigationCard(
              context,
              title: 'Community Health Alerts',
              subtitle: 'Stay updated on local health alerts',
              icon: Icons.notifications_active,
              color: Colors.redAccent,
              navigateTo: CommunityHealthAlertsScreen(),
            ),
            _buildNavigationCard(
              context,
              title: 'Settings',
              subtitle: 'Manage app preferences',
              icon: Icons.settings,
              color: Colors.blueAccent,
              navigateTo: SettingsScreen(),
            ),
            _buildNavigationCard(
              context,
              title: 'Profile',
              subtitle: 'View and edit your personal details',
              icon: Icons.person,
              color: Colors.purpleAccent,
              navigateTo:
                  UserProfileScreen(), // Navigates to the profile screen
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Widget navigateTo,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => navigateTo),
        );
      },
      child: Card(
        color: color.withOpacity(0.2),
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: color,
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey[800],
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.blueGrey[600],
                    ),
                  ),
                ],
              ),
              Spacer(),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.blueGrey[400],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
