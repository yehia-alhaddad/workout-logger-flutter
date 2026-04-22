import 'package:flutter/material.dart';

class PatientReportsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Patient Reports')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Reports Overview',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            _buildReportCard('Alice Brown', 'Heart Rate: 72 bpm',
                Icons.favorite, Colors.redAccent),
            _buildReportCard('David Lee', 'Blood Pressure: 130/85',
                Icons.local_hospital, Colors.blueAccent),
          ],
        ),
      ),
    );
  }

  Widget _buildReportCard(
      String name, String details, IconData icon, Color color) {
    return Card(
      color: color.withOpacity(0.1),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(details),
      ),
    );
  }
}
