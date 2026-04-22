import 'package:flutter/material.dart';

class SystemHealthScreen extends StatelessWidget {
  final List<Map<String, String>> systemMetrics = [
    {
      'title': 'Server Status',
      'status': 'Operational',
      'detail': 'All systems are running smoothly'
    },
    {
      'title': 'Database Health',
      'status': 'Good',
      'detail': 'No recent errors detected'
    },
    {
      'title': 'Network Connectivity',
      'status': 'Stable',
      'detail': 'Average latency: 32 ms'
    },
    {
      'title': 'API Response Time',
      'status': 'Moderate',
      'detail': 'Average response time: 250 ms'
    },
    {
      'title': 'User Activity',
      'status': 'High',
      'detail': '1,024 active users currently'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('System Health'),
        backgroundColor: Colors.lightBlue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'System Health Overview',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey[800],
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: systemMetrics.length,
                itemBuilder: (context, index) {
                  final metric = systemMetrics[index];
                  return _buildMetricCard(
                    metric['title']!,
                    metric['status']!,
                    metric['detail']!,
                    _getIconForStatus(metric['status']!),
                    _getColorForStatus(metric['status']!),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Builds a card for each system metric with title, status, and details
  Widget _buildMetricCard(
      String title, String status, String detail, IconData icon, Color color) {
    return Card(
      color: color.withOpacity(0.1),
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.3),
              child: Icon(icon, color: color, size: 30),
            ),
            SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  status,
                  style: TextStyle(fontSize: 16, color: color),
                ),
                SizedBox(height: 4),
                Text(
                  detail,
                  style: TextStyle(fontSize: 14, color: Colors.blueGrey[600]),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Returns an icon based on the system status
  IconData _getIconForStatus(String status) {
    switch (status) {
      case 'Operational':
      case 'Good':
        return Icons.check_circle;
      case 'Stable':
        return Icons.network_check;
      case 'Moderate':
        return Icons.hourglass_empty;
      case 'High':
        return Icons.warning;
      default:
        return Icons.info;
    }
  }

  // Returns a color based on the system status
  Color _getColorForStatus(String status) {
    switch (status) {
      case 'Operational':
      case 'Good':
        return Colors.green;
      case 'Stable':
        return Colors.blue;
      case 'Moderate':
        return Colors.orange;
      case 'High':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
