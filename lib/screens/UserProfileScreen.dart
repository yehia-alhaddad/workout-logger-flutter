import 'package:flutter/material.dart';

class UserProfileScreen extends StatefulWidget {
  @override
  _UserProfileScreenState createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  bool isEditing = false;

  final TextEditingController nameController =
      TextEditingController(text: 'ammar');
  final TextEditingController emailController =
      TextEditingController(text: 'ammmmar123@example.com');
  final TextEditingController phoneController =
      TextEditingController(text: '+60 4123456 7890');
  final TextEditingController addressController =
      TextEditingController(text: '123 Health St, jeddah');
  final TextEditingController dobController =
      TextEditingController(text: 'Jan 1, 2002');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User Profile'),
        backgroundColor: Colors.lightBlue,
        actions: [
          IconButton(
            icon: Icon(isEditing ? Icons.save : Icons.edit),
            onPressed: () {
              setState(() {
                isEditing = !isEditing;
              });
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage(
                    'assets/images/profile_placeholder.png'), // Add a placeholder image in assets
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: Text(
                'User Details',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            Divider(height: 40, thickness: 1.5),
            _buildEditableField('Name', nameController),
            _buildEditableField('Email', emailController),
            _buildEditableField('Phone', phoneController),
            _buildEditableField('Address', addressController),
            _buildEditableField('Date of Birth', dobController),
          ],
        ),
      ),
    );
  }

  // Builds each row with a label and an editable text field
  Widget _buildEditableField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 5),
          TextField(
            controller: controller,
            enabled: isEditing,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              filled: !isEditing, // Grey background for view mode
              fillColor: isEditing ? Colors.transparent : Colors.grey[200],
            ),
          ),
        ],
      ),
    );
  }
}
