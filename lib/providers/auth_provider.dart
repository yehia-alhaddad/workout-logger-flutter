/// Authentication Provider
///
/// Manages user authentication state, login, logout, and session handling

import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

/// Authentication state enumeration
enum AuthState {
  initial,
  loading,
  authenticated,
  unauthenticated,
  error,
}

/// Authentication provider for managing user sessions
class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  AuthState _state = AuthState.initial;
  User? _user;
  String? _errorMessage;

  /// Current authentication state
  AuthState get state => _state;

  /// Current logged-in user
  User? get user => _user;

  /// Error message if authentication failed
  String? get errorMessage => _errorMessage;

  /// Check if user is authenticated
  bool get isAuthenticated =>
      _state == AuthState.authenticated && _user != null;

  /// Check if authentication is in progress
  bool get isLoading => _state == AuthState.loading;

  /// Initialize and check for existing session
  Future<void> initialize() async {
    _state = AuthState.loading;
    notifyListeners();

    try {
      _user = await _authService.getCurrentUser();
      _state =
          _user != null ? AuthState.authenticated : AuthState.unauthenticated;
    } catch (e) {
      _state = AuthState.unauthenticated;
      _errorMessage = e.toString();
    }
    notifyListeners();
  }

  /// Login with email and password
  Future<bool> login(String email, String password) async {
    _state = AuthState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _user = await _authService.login(email, password);
      _state = AuthState.authenticated;
      notifyListeners();
      return true;
    } catch (e) {
      _state = AuthState.error;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Register new user
  Future<bool> register(String name, String email, String password) async {
    _state = AuthState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _user = await _authService.register(name, email, password);
      _state = AuthState.authenticated;
      notifyListeners();
      return true;
    } catch (e) {
      _state = AuthState.error;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Logout current user
  Future<void> logout() async {
    _state = AuthState.loading;
    notifyListeners();

    try {
      await _authService.logout();
    } catch (e) {
      debugPrint('Logout error: $e');
    }

    _user = null;
    _state = AuthState.unauthenticated;
    notifyListeners();
  }

  /// Reset password
  Future<bool> resetPassword(String email) async {
    _state = AuthState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      await _authService.resetPassword(email);
      _state = AuthState.unauthenticated;
      notifyListeners();
      return true;
    } catch (e) {
      _state = AuthState.error;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Clear error message
  void clearError() {
    _errorMessage = null;
    if (_state == AuthState.error) {
      _state = AuthState.unauthenticated;
    }
    notifyListeners();
  }

  /// Update user profile
  Future<bool> updateProfile({
    String? name,
    String? email,
    String? photoUrl,
  }) async {
    if (_user == null) return false;

    try {
      final updatedUser = await _authService.updateProfile(
        userId: _user!.id,
        name: name,
        email: email,
        photoUrl: photoUrl,
      );
      _user = updatedUser;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }
}
