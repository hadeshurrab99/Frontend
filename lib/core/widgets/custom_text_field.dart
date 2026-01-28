import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String? errorText;
  final bool isPassword;
  final bool isObscured;
  final VoidCallback? onToggleVisibility;
  final Function(String)? onChanged;
  // --- Dynamic color for the eye icon ---
  final Color? suffixIconColor;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.errorText,
    this.isPassword = false,
    this.isObscured = false,
    this.onToggleVisibility,
    this.onChanged,
    this.suffixIconColor, // Added to constructor
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 52,
          decoration: BoxDecoration(
            color: const Color(0xFF1B2D55).withOpacity(0.5),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: errorText != null
                  ? const Color(0xFFFF4B4B)
                  : const Color(0xFFFCFCFC).withOpacity(0.05),
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 19),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  onChanged: onChanged,
                  obscureText: isObscured,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: const TextStyle(color: Colors.white38),
                    border: InputBorder.none,
                  ),
                ),
              ),
              if (isPassword)
                GestureDetector(
                  onTap: onToggleVisibility,
                  child: Icon(
                    isObscured ? Icons.visibility_off_outlined : Icons.visibility,
                    // LOGIC: Use passed color (Orange) or default to Blue (0xFF00A3FE)
                    color: suffixIconColor ?? const Color(0xFF00A3FE),
                    size: 20,
                  ),
                ),
            ],
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 16),
            child: Text(errorText!, style: const TextStyle(color: Color(0xFFFF4B4B), fontSize: 11)),
          ),
      ],
    );
  }
}