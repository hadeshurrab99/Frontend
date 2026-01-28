import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/gradient_auth_divider.dart';
import '../../view_models/login_view_model.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<LoginViewModel>(context);
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFF0A1120),
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          // Background Layers (Stay Fixed)
          Positioned.fill(
            child: Opacity(
              opacity: 0.40,
              child: Image.asset('assets/images/boy_cotch_tr_login.png', fit: BoxFit.cover),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color.fromRGBO(10, 17, 32, 0.0), Color.fromRGBO(10, 17, 32, 0.9)],
                ),
              ),
            ),
          ),

          // Main Content
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 27, vertical: 6),
                        child: Column(
                          children: [
                            // 1. Top Margin & Logo
                            SizedBox(height: screenHeight * 0.04),
                            Image.asset('assets/images/logo_screens_icons.png', width: 120, height: 40),

                            // 2. Main Spacing (Flexible)
                            SizedBox(height: screenHeight * 0.08),

                            // 3. Title
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Bon retour parmi\nnous !",
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontSize: screenHeight < 700 ? 28 : 32, // Smart scaling
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF00A3FE),
                                  height: 1.1,
                                ),
                              ),
                            ),

                            const SizedBox(height: 24), // Tighter gap

                            // 4. Fields
                            _buildInput(
                              controller: _emailController,
                              hint: "example@email.com",
                              error: viewModel.emailError,
                              onChanged: (v) => viewModel.validateEmail(v),
                            ),

                            const SizedBox(height: 16), // Reduced from 24

                            _buildInput(
                              controller: _passwordController,
                              hint: "••••••••",
                              isPassword: true,
                              isObscured: !viewModel.isPasswordVisible,
                              error: viewModel.passwordError,
                              onChanged: (v) => viewModel.validatePassword(v),
                              onToggle: () => viewModel.togglePasswordVisibility(),
                            ),

                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () => viewModel.navigateToForgotPassword(context),
                                child: const Text("Mot de passe oublié ?", style: TextStyle(color: Colors.white, fontSize: 13)),
                              ),
                            ),

                            const SizedBox(height: 8),

                            // 5. Button
                            SizedBox(
                              width: double.infinity,
                              height: 55,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF00A3FE),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                ),
                                onPressed: () => viewModel.login(context, _emailController.text, _passwordController.text),
                                child: const Text("Se connecter", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                              ),
                            ),

                            const SizedBox(height: 30),
                            // 6. Divider
                           // SECTION: Gradient Divider (OU)
                            const GradientAuthDivider(),

                            const SizedBox(height: 30),

                            // 7. Google
                            SizedBox(
                              width: double.infinity,
                              height: 55,
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                ),
                                onPressed: () => viewModel.loginWithGoogle(context),
                                icon: Image.asset('assets/images/google_icon.png', height: 22),
                                label: const Text("Continuer avec Google", style: TextStyle(fontWeight: FontWeight.w600)),
                              ),
                            ),

                            // 8. Pushing everything else up
                            const Spacer(),

                            // 9. Footer register
                            // Inside the footer of LoginScreen
                            Padding(
                              padding: const EdgeInsets.only(bottom: 50, top: 20),
                              child: Wrap(
                                alignment: WrapAlignment.center,
                                children: [
                                  const Text("Vous n’avez pas encore de compte ? ",
                                      style: TextStyle(color: Colors.white, fontSize: 12.5)),
                                  GestureDetector(
                                    // LINKING HERE: Calls the ViewModel navigation logic
                                    onTap: () => viewModel.navigateToRegister(context),
                                    child: const Text(
                                      "Créer un compte",
                                      style: TextStyle(
                                        color: Color(0xFFFFA500), // Orange color from design
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12.5,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Helpers
  Widget _buildInput({required TextEditingController controller, required String hint, String? error, Function(String)? onChanged, bool isPassword = false, bool isObscured = false, VoidCallback? onToggle}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 52, // Slightly reduced height from 56
          decoration: BoxDecoration(
            color: const Color(0xFF1B2D55).withOpacity(0.5),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: error != null ? const Color(0xFFFF4B4B) : const Color(0xFFFCFCFC).withOpacity(0.05)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 19),
          child: Row(
            children: [
              Expanded(child: TextField(controller: controller, onChanged: onChanged, obscureText: isObscured, style: const TextStyle(color: Colors.white, fontSize: 13), decoration: InputDecoration(hintText: hint, hintStyle: const TextStyle(color: Colors.white38), border: InputBorder.none))),
              if (isPassword) GestureDetector(onTap: onToggle, child: Icon(isObscured ? Icons.visibility_off_outlined : Icons.visibility, color: const Color(0xFF00A3FE), size: 20)),
            ],
          ),
        ),
        if (error != null) Padding(padding: const EdgeInsets.only(top: 4, left: 16), child: Text(error, style: const TextStyle(color: Color(0xFFFF4B4B), fontSize: 11))),
      ],
    );
  }

  Widget _buildLine(bool left) => Expanded(child: Container(height: 1, color: left ? const Color(0xFF00D27A).withOpacity(0.5) : const Color(0xFF00A3FE).withOpacity(0.5)));
}