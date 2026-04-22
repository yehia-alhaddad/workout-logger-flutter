import 'package:flutter/material.dart';

class DoctorDashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Doctor Dashboard'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Welcome, Dr. Smith',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            _buildStatisticCard(
              'Total Patients',
              '87',
              Icons.person,
              Colors.blueAccent,
              onTap: () {
                Navigator.pushNamed(context, '/patientList');
              },
            ),
            SizedBox(height: 12),
            _buildStatisticCard(
              'Appointments Today',
              '12',
              Icons.calendar_today,
              Colors.green,
              onTap: () {
                Navigator.pushNamed(context, '/appointments');
              },
            ),
            SizedBox(height: 12),
            _buildStatisticCard(
              'Alerts Requiring Attention',
              '3',
              Icons.warning,
              Colors.redAccent,
              onTap: () {
                Navigator.pushNamed(context, '/alerts');
              },
            ),
            SizedBox(height: 24),
            Text(
              'Daily Overview',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView(
                children: [
                  _buildOverviewCard(
                    title: 'Upcoming Appointment',
                    description: 'Alice Brown - 11:00 AM',
                    icon: Icons.schedule,
                    color: Colors.blue,
                    onTap: () {
                      Navigator.pushNamed(context, '/appointmentDetails');
                    },
                  ),
                  _buildOverviewCard(
                    title: 'Patient Follow-Up Needed',
                    description: 'David Lee - Blood Pressure Monitoring',
                    icon: Icons.local_hospital,
                    color: Colors.orange,
                    onTap: () {
                      Navigator.pushNamed(context, '/followUpDetails');
                    },
                  ),
                  _buildOverviewCard(
                    title: 'New Alert',
                    description: 'John Doe - High Heart Rate Detected',
                    icon: Icons.error,
                    color: Colors.redAccent,
                    onTap: () {
                      Navigator.pushNamed(context, '/alertDetails');
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Builds a card for displaying a statistic with a clickable feature
  Widget _buildStatisticCard(
      String title, String value, IconData icon, Color color,
      {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: color.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: color,
                child: Icon(icon, color: Colors.white),
              ),
              SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 8),
                  Text(
                    value,
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: color),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Builds a card for overview items with a clickable feature
  Widget _buildOverviewCard({
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 3,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
        trailing: Icon(Icons.arrow_forward_ios, color: color),
        onTap: onTap,
      ),
    );
  }
}
