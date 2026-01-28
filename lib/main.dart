import 'package:coach_sportif/view_models/register_view_model.dart';
import 'package:coach_sportif/views/auth/register_screen.dart' hide LoginScreen;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// --- Import new and old files ---
import 'services/auth_service.dart'; // <-- 1. Import the new service
import 'view_models/onboarding_view_model.dart';
import 'view_models/login_view_model.dart';
import 'views/screens/splash_screen.dart';
import 'views/screens/onboarding_screen.dart';
import 'views/auth/login_screen.dart';

// Ensure HomeScreen exists or add it
// import 'views/screens/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        // --- Provide Services and ViewModels ---

        // 2. Create and provide AuthService to be available globally in the app
        Provider<AuthService>(create: (_) => AuthService()),

        // 3. Provide ViewModels that depend on other services
        //    We use ChangeNotifierProxyProvider or 'create' with 'context.read'
        ChangeNotifierProvider<LoginViewModel>(
          create: (context) => LoginViewModel(
            // Read the provided service from the previous step and pass it
            context.read<AuthService>(),
          ),
        ),

        // 4. Provide other ViewModels that do not have dependencies
        ChangeNotifierProvider<OnboardingViewModel>(
          create: (_) => OnboardingViewModel(),
        ),

        ChangeNotifierProvider<RegisterViewModel>(
          create: (context) => RegisterViewModel(
            context.read<AuthService>(),
          ),
        ),
      ],
      // The application is now ready to launch
      child: const MarcoApp(),
    ),
  );
}

class MarcoApp extends StatelessWidget {
  const MarcoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/', // '/splash' or '/login' depending on application logic
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
      },
    );
  }
}