import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/onboarding_model.dart';

class OnboardingViewModel extends ChangeNotifier {
  // Data for the three onboarding pages
  final List<OnboardingPageModel> pages = [
    OnboardingPageModel(
      title: "Bienvenue !",
      description: "Le premier coach sportif intelligent pensé pour les utilisateurs marocains.",
      imagePath: "assets/images/girl_splash_screen_first_icon.png",
      buttonText: "Commencer",
    ),
    OnboardingPageModel(
      title: "Un programme sur mesure",
      description: "Des entraînements personnalisés selon votre niveau, votre temps et votre espace.",
      imagePath: "assets/images/boy_splash_screen_middle_icon.png",
      buttonText: "Suivant",
    ),
    OnboardingPageModel(
      title: "Un coach qui vous parle",
      description: "Posez vos questions et laissez le coach IA vous guider et vous motiver.",
      imagePath: "assets/images/boy_last_splash_icon.png",
      buttonText: "Créer un compte",
    ),
  ];

  // Logic to save the "completed" status to local storage
  Future<void> markOnboardingAsCompleted() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasSeenOnboarding', true);
  }
}