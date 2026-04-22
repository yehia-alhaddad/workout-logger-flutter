// ignore: unused_import
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mobile_app/repositories/user_auth_repositories.dart';


// lib/services/user_auth_service.dart

import 'package:mobile_app/models/user_auth.dart';


class UserAuthService {
  final UserAuthRepository _userAuthRepository = UserAuthRepository();

  // Add User Authentication
  Future<void> addUserAuth(UserAuth userAuth) async {
    try {
      await _userAuthRepository.addUserAuth(userAuth);
    } catch (e) {
      throw Exception('Failed to add user authentication: $e');
    }
  }

  // Get User Authentication by UID
  Future<UserAuth?> getUserAuth(String uid) async {
    try {
      return await _userAuthRepository.getUserAuth(uid);
    } catch (e) {
      throw Exception('Failed to get user authentication: $e');
    }
  }

  // Update User Authentication
  Future<void> updateUserAuth(String uid, UserAuth updatedAuth) async {
    try {
      await _userAuthRepository.updateUserAuth(uid, updatedAuth);
    } catch (e) {
      throw Exception('Failed to update user authentication: $e');
    }
  }
}

