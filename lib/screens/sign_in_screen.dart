import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';

class SignInScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sign In')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email, color: Colors.lightBlue),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock, color: Colors.lightBlue),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                await signInUser(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlue,
              ),
              child: Text('Sign In'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> signInUser(BuildContext context) async {
    try {
      final firestore = FirebaseFirestore.instance;

      // Hash the entered password
      var bytes = utf8.encode(passwordController.text);
      var hashedPassword = sha256.convert(bytes).toString();

      // Retrieve user document from Firestore based on email and hashed password
      QuerySnapshot querySnapshot = await firestore
          .collection('User_Auth')
          .where('Email', isEqualTo: emailController.text.trim())
          .where('Password', isEqualTo: hashedPassword)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        // Extract role from the document
        String role = querySnapshot.docs[0]['Role'];

        // Navigate based on role
        if (role == 'Admin') {
          Navigator.pushReplacementNamed(context, '/adminDashboard');
        } else if (role == 'Doctor') {
          Navigator.pushReplacementNamed(context, '/doctorDashboard');
        } else {
          Navigator.pushReplacementNamed(context, '/userHome');
        }
      } else {
        showErrorDialog(context, 'Invalid email or password.');
      }
    } catch (e) {
      print('Failed to sign in: $e');
      showErrorDialog(
          context, 'Failed to sign in. Please check your credentials.');
    }
  }

  void showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }
}
