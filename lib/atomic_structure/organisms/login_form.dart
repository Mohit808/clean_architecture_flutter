import 'package:flutter/material.dart';
import '../atoms/app_button.dart';
import '../molecules/email_input.dart';

class LoginForm extends StatelessWidget {
  final VoidCallback onLogin;

  const LoginForm({super.key, required this.onLogin});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();

    return Column(
      children: [
        EmailInput(controller: emailController),
        const SizedBox(height: 16),
        AppButton(
          title: 'Login',
          onTap: onLogin,
        ),
      ],
    );
  }
}