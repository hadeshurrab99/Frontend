import 'package:flutter/material.dart';
import '../core/utils/validation_mixin.dart';
import '../services/auth_service.dart';

class RegisterViewModel extends ChangeNotifier with ValidationMixin {
  final AuthService _authService;

  RegisterViewModel(this._authService);

  // --- State Variables ---
  bool _isLoading = false;
  bool _isPasswordVisible = false;

  // Error Strings
  String? _nameError;
  String? _emailError;
  String? _passwordError;

  // --- Getters ---
  bool get isLoading => _isLoading;
  bool get isPasswordVisible => _isPasswordVisible;
  String? get nameError => _nameError;
  String? get emailError => _emailError;
  String? get passwordError => _passwordError;

  // --- Actions ---

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  // Real-time validation
  void validateNameField(String value) {
    if (value.isEmpty) {
      _nameError = "Le nom est requis";
    } else {
      _nameError = null;
    }
    notifyListeners();
  }

  void validateEmailField(String value) {
    _emailError = validateEmail(value); // From Mixin
    notifyListeners();
  }

  void validatePasswordField(String value) {
    _passwordError = validatePassword(value); // From Mixin
    notifyListeners();
  }

  // --- Registration Logic ---
  Future<void> register(BuildContext context, String name, String email, String password) async {
    // 1. Final check
    validateNameField(name);
    validateEmailField(email);
    validatePasswordField(password);

    if (_nameError == null && _emailError == null && _passwordError == null) {
      _setLoading(true);
      try {
        // Logic to call authService.register(...)
        debugPrint("Registering user: $email");
        await Future.delayed(const Duration(seconds: 2)); // Simulating API

        if (context.mounted) {
          Navigator.pushReplacementNamed(context, '/home');
        }
      } catch (e) {
        debugPrint("Registration Error: $e");
      } finally {
        _setLoading(false);
      }
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}