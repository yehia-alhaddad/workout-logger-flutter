import 'package:flutter/material.dart';
import 'UserManagementScreen.dart';
import 'SystemHealthAlertsScreen.dart';

class AdminDashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Admin Dashboard'),
        backgroundColor: Colors.lightBlue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Admin Overview',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey[800],
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            _buildDashboardCard('Total Users', '5,678', Colors.blueAccent),
            _buildDashboardCard('Total Doctors', '234', Colors.greenAccent),
            _buildDashboardCard('Open Alerts', '8', Colors.redAccent),
            SizedBox(height: 30),
            _buildNavigationButton(
              context,
              'Manage Users',
              Icons.people,
              Colors.deepPurpleAccent,
              ManageUsersScreen(),
            ),
            _buildNavigationButton(
              context,
              'System Health',
              Icons.health_and_safety,
              Colors.orangeAccent,
              SystemHealthScreen(),
            ),
          ],
        ),
      ),
    );
  }

  // Builds a dashboard statistic card
  Widget _buildDashboardCard(String title, String value, Color color) {
    return Card(
      color: color.withOpacity(0.1),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, color: color),
        ),
        subtitle: Text(value, style: TextStyle(fontSize: 20, color: color)),
      ),
    );
  }

  // Builds a navigation button for different admin actions
  Widget _buildNavigationButton(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    Widget navigateTo,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => navigateTo),
        );
      },
      child: Card(
        color: color.withOpacity(0.1),
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: color,
                child: Icon(icon, color: Colors.white),
              ),
              SizedBox(width: 15),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey[800],
                  ),
                ),
              ),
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
