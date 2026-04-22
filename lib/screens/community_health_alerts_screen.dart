import 'package:flutter/material.dart';

class CommunityHealthAlertsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Community Health Alerts')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Latest Health Alerts',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            _buildAlertCard(
              title: 'COVID-19 Update',
              description: 'New COVID-19 cases reported in your area.',
              icon: Icons.warning,
              color: Colors.redAccent,
            ),
            _buildAlertCard(
              title: 'Flu Season Alert',
              description: 'Increased flu cases in your community.',
              icon: Icons.sick,
              color: Colors.blueAccent,
            ),
            _buildAlertCard(
              title: 'Weather Impact',
              description: 'High pollen count, watch out for allergies!',
              icon: Icons.cloud,
              color: Colors.greenAccent,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertCard({
    required String title,
    required String description,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      color: color.withOpacity(0.1),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(
          title,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(description),
      ),
    );
  }
}
