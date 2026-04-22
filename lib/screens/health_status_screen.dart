import 'package:flutter/material.dart';

class HealthStatusScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Health Status')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Your Health Status',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            _buildHealthCard(
              title: 'Heart Rate',
              value: '72 bpm',
              color: Colors.redAccent,
              icon: Icons.favorite,
            ),
            _buildHealthCard(
              title: 'Blood Pressure',
              value: '120/80',
              color: Colors.blueAccent,
              icon: Icons.local_hospital,
            ),
            _buildHealthCard(
              title: 'Oxygen Level',
              value: '98%',
              color: Colors.greenAccent,
              icon: Icons.bubble_chart,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHealthCard({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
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
        subtitle: Text(value, style: TextStyle(fontSize: 16)),
      ),
    );
  }
}
