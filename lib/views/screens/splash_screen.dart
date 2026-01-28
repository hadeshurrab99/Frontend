import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkOnboardingStatus();
  }

  // Logic to determine the next screen based on user history
  Future<void> _checkOnboardingStatus() async {
    // 1. Simulate splash delay for branding (3 seconds)
    await Future.delayed(const Duration(seconds: 2));

    // 2. Check local storage for onboarding status
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    bool hasSeenOnboarding = prefs.getBool('hasSeenOnboarding') ?? false;

    // 3. Navigate to the appropriate screen
    if (mounted) {
      if (hasSeenOnboarding) {
        Navigator.pushReplacementNamed(context, '/login');
      } else {
        Navigator.pushReplacementNamed(context, '/onboarding');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1120), // App specific dark navy color
      body: Center(
        // Using Center widget ensures the logo is perfectly centered on ANY device
        child: Image.asset(
          'assets/images/logo_first_b_icon.png',
          // Precise dimensions from design specs
          width: 117.26,
          height: 192.7,
          fit: BoxFit.contain, // Maintains aspect ratio without distortion
        ),
      ),
    );
  }
}