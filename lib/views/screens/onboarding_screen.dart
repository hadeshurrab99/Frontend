import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../view_models/onboarding_view_model.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Access ViewModel (UI logic separated)
    final viewModel = Provider.of<OnboardingViewModel>(context, listen: false);

    return Scaffold(
      body: Stack(
        children: [
          // 1. Background Image Slider
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentIndex = index),
            itemCount: viewModel.pages.length,
            itemBuilder: (context, index) {
              return Image.asset(
                viewModel.pages[index].imagePath,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              );
            },
          ),

          // 2. Top Navigation (Centered Logo & Back Button)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Back Button (Visible after first page)
                  if (_currentIndex > 0)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () => _pageController.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        ),






                      ),
                    ),
                     ],
              ),
            ),
          ),
// 2. Logo Positioned Exactly (Previous Request)
          Positioned(
            top: 68.38,
            left: 0,
            right: 0,
            child: Align(
              alignment: Alignment.topCenter,
              child: Opacity(
                opacity: 1.0,
                child: Image.asset(
                  'assets/images/logo_screens_icons.png',
                  width: 128.9,
                  height: 43.0,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),

          // 3. Back Button Positioned Exactly (New Request)
          if (_currentIndex > 0)
            Positioned(
              top: 64.88,   // Exact top position
              left: 24,     // Exact left position
              width: 50,    // Exact width
              height: 50,   // Exact height
              child: GestureDetector(
                onTap: () => _pageController.previousPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3), // Background style
                    borderRadius: BorderRadius.circular(30), // Radius 30px
                  ),
                  // Ensure icon is centered within the 50x50 circle
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.white,
                    size: 18, // Icon size
                  ),
                ),
              ),
            ),
          // 3. Bottom Glassy Container (Original Vertical Layout)
          Align(
            alignment: Alignment.bottomCenter,
            child: _buildBottomContainer(viewModel),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomContainer(OnboardingViewModel viewModel) {
    final page = viewModel.pages[_currentIndex];
    bool isLast = _currentIndex == viewModel.pages.length - 1;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
      decoration: const BoxDecoration(
        color: Color(0xCC0A1120), // Navy Transparent #0A1120CC
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title
          Text(
            page.title,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          // Description
          Text(
            page.description,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70, fontSize: 16, height: 1.5),
          ),
          const SizedBox(height: 30),

          // --- ORIGINAL LAYOUT: Dots Centered ABOVE the Button ---

          // 4. Circular Indicators
          _buildDotIndicators(viewModel.pages.length),

          const SizedBox(height: 30),

          // 5. Action Button (Full Width / Centered)
          _buildActionButton(viewModel, isLast, page.buttonText),
        ],
      ),
    );
  }

  Widget _buildDotIndicators(int length) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(length, (index) {
        bool isActive = _currentIndex == index;
        bool isLastDot = (index == length - 1);
        bool isLastActive = isActive && isLastDot;

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 5),
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            // Gradient only for the last active dot
            gradient: isLastActive
                ? const LinearGradient(colors: [Color(0xFF00D27A), Color(0xFF00A3FE)])
                : null,
            color: isLastActive
                ? null
                : (isActive ? const Color(0xFFFF9F1C) : Colors.white24),
          ),
        );
      }),
    );
  }

  Widget _buildActionButton(OnboardingViewModel viewModel, bool isLast, String buttonText) {
    return Container(
      width: double.infinity, // Full width button as per original design
      height: 60,
      decoration: BoxDecoration(
        // Gradient for the last screen
        gradient: isLast
            ? const LinearGradient(colors: [Color(0xFF00D27A), Color(0xFF00A3FE)])
            : null,
        // Orange for previous screens
        color: isLast ? null : const Color(0xFFFF9F1C),
        borderRadius: BorderRadius.circular(30),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        onPressed: () async {
          if (isLast) {
            await viewModel.markOnboardingAsCompleted();
            if (mounted) Navigator.pushReplacementNamed(context, '/login');
          } else {
            _pageController.nextPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          }
        },
        child: Text(
          buttonText,
          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}