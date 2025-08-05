import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../widgets/custom_text_form_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/social_login_buttons.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Form(
            key: formKey,
            child: Column(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(
                    'assets/icons/logo2.png',
                    width: 180,
                    height: 180,
                  ),
                ),

                const Text(
                  "Create your Account",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 20),
                const CustomTextFormField(label: "Email"),
                const SizedBox(height: 16),
                const CustomTextFormField(label: "Password", obscureText: true),
                const SizedBox(height: 16),
                const CustomTextFormField(
                  label: "Confirm Password",
                  obscureText: true,
                ),
                const SizedBox(height: 24),
                PrimaryButton(
                  label: "Sign up",
                  onPressed: () {
                    if (formKey.currentState!.validate()) {}
                  },
                ),
                const SizedBox(height: 20),
                const Center(child: Text("- Or sign up with -")),
                const SizedBox(height: 16),
                const SocialLoginButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
