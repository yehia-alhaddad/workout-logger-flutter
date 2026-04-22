// ignore: unused_import
import 'package:cloud_firestore/cloud_firestore.dart';

enum UserRole { Admin, Doctor, User }

class User {
  final String uid;
  final String email;
  final String name;
  final String password;
  final String role;
  final String location;

  User({
    required this.uid,
    required this.email,
    required this.name,
    required this.password,
    required this.role,
    required this.location,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      uid: json['uid'],
      email: json['email'],
      name: json['name'],
      password: json['password'],
      role: json['Role'],
      location: json['location'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
      'password': password,
      'Role': role,
      'location': location,
    };
  }
}
