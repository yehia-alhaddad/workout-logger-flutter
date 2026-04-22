import 'package:flutter/material.dart';

class ManageUsersScreen extends StatelessWidget {
  final List<Map<String, String>> users = [
    {'name': 'Alice Johnson', 'status': 'Active', 'role': 'User'},
    {'name': 'Dr. Smith', 'status': 'Active', 'role': 'Doctor'},
    {'name': 'Bob Williams', 'status': 'Inactive', 'role': 'Admin'},
    {'name': 'Emily Davis', 'status': 'Pending', 'role': 'User'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Manage Users'),
        backgroundColor: Colors.lightBlue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'User Management Panel',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey[800],
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];
                  return _buildUserCard(
                    user['name']!,
                    user['status']!,
                    user['role']!,
                    user['status'] == 'Active'
                        ? Icons.check_circle
                        : Icons.warning,
                    user['status'] == 'Active'
                        ? Colors.green
                        : Colors.redAccent,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Builds a user card with name, status, role, and actions
  Widget _buildUserCard(
      String name, String status, String role, IconData icon, Color color) {
    return Card(
      color: Colors.grey[100],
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
                  name,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  '$role - $status',
                  style: TextStyle(fontSize: 14, color: Colors.blueGrey[600]),
                ),
              ],
            ),
            Spacer(),
            PopupMenuButton<String>(
              icon: Icon(Icons.more_vert, color: Colors.blueGrey[800]),
              onSelected: (value) {
                // Handle actions based on selection
              },
              itemBuilder: (BuildContext context) => [
                PopupMenuItem(
                  value: 'View',
                  child: Row(
                    children: [
                      Icon(Icons.visibility, color: Colors.blue),
                      SizedBox(width: 8),
                      Text('View Profile'),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'Edit',
                  child: Row(
                    children: [
                      Icon(Icons.edit, color: Colors.orange),
                      SizedBox(width: 8),
                      Text('Edit User'),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'Delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete, color: Colors.red),
                      SizedBox(width: 8),
                      Text('Delete User'),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
