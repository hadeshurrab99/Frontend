// lib/services/auth_service.dart

import 'package:flutter/foundation.dart';

class AuthService {
  /// Attempts to log in the user with email and password.
  /// Returns true on success, throws an exception on failure.
  Future<bool> login(String email, String password) async {
    // This is where you would put your http.post, Dio, or other API call logic.
    debugPrint("AuthService: Logging in with $email");

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Simulate a potential API failure for demonstration
    if (email.contains("fail")) {
      throw Exception("Invalid credentials from API");
    }

    // On success, return a value indicating success (e.g., true, or a User object)
    return true;
  }

  /// Logs the user in with Google.
  Future<void> loginWithGoogle() async {
    debugPrint("AuthService: Initiating Google Sign-In");
    // All Google Sign-In logic would go here.
    await Future.delayed(const Duration(seconds: 2));
  }
}
