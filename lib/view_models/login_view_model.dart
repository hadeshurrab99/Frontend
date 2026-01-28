// lib/view_models/login_view_model.dart

import 'package:flutter/material.dart';
import '../core/utils/validation_mixin.dart';
import '../services/auth_service.dart'; // Import the new service

class LoginViewModel extends ChangeNotifier with ValidationMixin {
  // --- DEPENDENCIES ---
  final AuthService _authService;

  // --- STATE VARIABLES ---
  bool _isPasswordVisible = false;
  bool _isLoading = false;
  String? _emailError;
  String? _passwordError;
  String? _apiError; // New state to hold errors from the API

  // --- CONSTRUCTOR ---
  // The AuthService is now "injected" via the constructor.
  LoginViewModel(this._authService);

  // --- GETTERS ---
  bool get isPasswordVisible => _isPasswordVisible;
  bool get isLoading => _isLoading;
  String? get emailError => _emailError;
  String? get passwordError => _passwordError;
  String? get apiError => _apiError; // Getter for the new error state

  // --- ACTIONS ---

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  void onEmailChanged(String value) {
    if (_emailError != null) _emailError = null; // Clear error on change
    _emailError = validateEmail(value);
    notifyListeners();
  }

  void onPasswordChanged(String value) {
    if (_passwordError != null) _passwordError = null; // Clear error on change
    _passwordError = validatePassword(value);
    notifyListeners();
  }

  // --- AUTHENTICATION LOGIC ---

  Future<void> login(BuildContext context, String email, String password) async {
    // 1. Clear previous API errors and run final validation
    _apiError = null;
    _emailError = validateEmail(email);
    _passwordError = validatePassword(password);
    notifyListeners();

    if (_emailError != null || _passwordError != null) return;

    // 2. Start Loading State
    _setLoading(true);

    try {
      // 3. Delegate the API call to the AuthService
      final bool success = await _authService.login(email, password);

      // 4. Navigate on Success
      if (success && context.mounted) {
        Navigator.pushReplacementNamed(context, '/home');
      }
    } catch (e) {
      // 5. Handle errors from the service
      debugPrint("Login Error: $e");
      _apiError = "Login failed. Please check your credentials."; // User-friendly message
    } finally {
      // 6. Stop Loading State
      _setLoading(false);
    }
  }

  Future<void> loginWithGoogle(BuildContext context) async {
    _setLoading(true);
    _apiError = null;
    notifyListeners();

    try {
      await _authService.loginWithGoogle();
      if (context.mounted) {
        Navigator.pushReplacementNamed(context, '/home');
      }
    } catch (e) {
      _apiError = "Google Sign-In failed. Please try again.";
    } finally {
      _setLoading(false);
    }
  }

  // --- NAVIGATION ---

  void navigateToForgotPassword(BuildContext context) =>
      Navigator.pushNamed(context, '/forgot_password');

  void navigateToRegister(BuildContext context) =>
      Navigator.pushNamed(context, '/register');

  // --- PRIVATE HELPERS ---
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
