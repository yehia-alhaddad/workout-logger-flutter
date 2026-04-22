// lib/utils/roles_util.dart

import 'package:mobile_app/models/users.dart';

class RolesUtil {
  static String getRoleName(UserRole role) {
    switch (role) {
      case UserRole.Admin:
        return 'Admin';
      case UserRole.Doctor:
        return 'Doctor';
      case UserRole.User:
        return 'User';
      default:
        return 'Unknown';
    }
  }

  static UserRole stringToRole(String roleString) {
    switch (roleString) {
      case 'Admin':
        return UserRole.Admin;
      case 'Doctor':
        return UserRole.Doctor;
      case 'User':
        return UserRole.User;
      default:
        throw ArgumentError('Invalid role string: $roleString');
    }
  }
}
