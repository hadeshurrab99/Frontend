import 'package:flutter/material.dart';

class GradientAuthDivider extends StatelessWidget {
  const GradientAuthDivider({super.key});

  @override
  Widget build(BuildContext context) {
    // Exact colors from AI COLOR dark
    const Color greenAI = Color(0xFF00D27A);
    const Color blueAI = Color(0xFF00A3FE);

    return Container(
      height: 18,
      margin: const EdgeInsets.symmetric(vertical: 24),
      child: Row(
        children: [
          // Left Line: Responsive width
          Expanded(
            child: Container(
              height: 1,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [Colors.transparent, greenAI],
                ),
              ),
            ),
          ),
          const SizedBox(width: 15),
          // Text "OU": Readex Pro 14px
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [greenAI, blueAI],
            ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
            child: const Text(
              "OU",
              style: TextStyle(
                fontFamily: 'Readex Pro',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 15),
          // Right Line: Responsive width
          Expanded(
            child: Container(
              height: 1,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [blueAI, Colors.transparent],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}