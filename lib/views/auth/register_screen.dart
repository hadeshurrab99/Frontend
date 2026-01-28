import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../view_models/register_view_model.dart';
import '../../core/widgets/custom_text_field.dart';
import '../../core/widgets/gradient_auth_divider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // Input controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<RegisterViewModel>(context);

    // Design colors
    const Color orangeCTA = Color(0xFFFE9C0F);
    const Color primaryBlue = Color(0xFF00A3FE);

    return Scaffold(
      backgroundColor: const Color(0xFF0A1120),
      resizeToAvoidBottomInset: true, // Prevents keyboard from breaking the layout
      body: Stack(
        children: [
          // 1. Fixed Background Image
          Positioned.fill(
            child: Opacity(
              opacity: 0.40,
              child: Image.asset(
                  'assets/images/girl_cotch_tr_register.png',
                  fit: BoxFit.cover
              ),
            ),
          ),

          // 2. Responsive Content Layer
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: ConstrainedBox(
                    // This ensures the column is at least the height of the screen
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 27),
                        child: Column(
                          children: [
                            // LOGO: Precise dimensions and top margin
                            const SizedBox(height: 68.38),
                            Image.asset(
                              'assets/images/logo_screens_icons.png',
                              width: 128.9,
                              height: 43.01,
                            ),

                            const SizedBox(height: 60),

                            // TITLE: "Créer un compte" in Orange
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Créer un compte",
                                style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontSize: 32,
                                  fontWeight: FontWeight.w700,
                                  color: orangeCTA,
                                  height: 1.1,
                                ),
                              ),
                            ),

                            const SizedBox(height: 30),

                            // NAME FIELD
                            CustomTextField(
                              controller: _nameController,
                              hint: "Nom & Prénom",
                              onChanged: (v) => viewModel.validateNameField(v),
                              errorText: viewModel.nameError,
                            ),

                            const SizedBox(height: 16),

                            // EMAIL FIELD
                            CustomTextField(
                              controller: _emailController,
                              hint: "Adresse e-mail ou Numéro de téléphone",
                              onChanged: (v) => viewModel.validateEmailField(v),
                              errorText: viewModel.emailError,
                            ),

                            const SizedBox(height: 16),

                            // PASSWORD FIELD: With Orange Eye Icon
                            CustomTextField(
                              controller: _passwordController,
                              hint: "Mot de passe",
                              isPassword: true,
                              isObscured: !viewModel.isPasswordVisible,
                              errorText: viewModel.passwordError,
                              suffixIconColor: orangeCTA, // Requested: Orange eye icon
                              onToggleVisibility: () => viewModel.togglePasswordVisibility(),
                              onChanged: (v) => viewModel.validatePasswordField(v),
                            ),

                            const SizedBox(height: 30),

                            // MAIN ACTION BUTTON: "Continuer" in Orange
                            SizedBox(
                              width: double.infinity,
                              height: 55,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: orangeCTA,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30)
                                  ),
                                ),
                                onPressed: viewModel.isLoading
                                    ? null
                                    : () => viewModel.register(
                                    context,
                                    _nameController.text,
                                    _emailController.text,
                                    _passwordController.text
                                ),
                                child: viewModel.isLoading
                                    ? const CircularProgressIndicator(color: Colors.white)
                                    : const Text(
                                  "Continuer",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold
                                  ),
                                ),
                              ),
                            ),


                            // THE SPACER: This pushes the footer to the bottom of the page
                            const Spacer(),

                            // FOOTER: Link to Login
                            Padding(
                              padding: const EdgeInsets.only(bottom: 40, top: 20),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(
                                      "Vous avez déjà un compte ?",
                                      style: TextStyle(color: Colors.white)
                                  ),
                                  GestureDetector(
                                    onTap: () => Navigator.pop(context),
                                    child: const Text(
                                      " Se connecter",
                                      style: TextStyle(
                                          color: primaryBlue,
                                          fontWeight: FontWeight.bold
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
}