import 'package:flutter/material.dart';

class AuthViewModel extends ChangeNotifier {
  // Logic to toggle password visibility
  bool isPasswordVisible = false;

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  // Future logic for login/register functions
  void login(String email, String password) {
    debugPrint("Logging in with: $email");
  }

  void register(String name, String email, String password) {
    debugPrint("Registering user: $name");
  }
}