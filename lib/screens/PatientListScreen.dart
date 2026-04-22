import 'package:flutter/material.dart';

class PatientListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Patient List')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'My Patients',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            _buildPatientCard('Alice Brown', 'Ongoing Treatment', Icons.person,
                Colors.blueAccent),
            _buildPatientCard('David Lee', 'Follow-up Needed',
                Icons.person_outline, Colors.orangeAccent),
          ],
        ),
      ),
    );
  }

  Widget _buildPatientCard(
      String name, String status, IconData icon, Color color) {
    return Card(
      color: color.withOpacity(0.1),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(status),
        trailing: Icon(Icons.chevron_right),
        onTap: () {
          // Navigate to patient details
        },
      ),
    );
  }
}
