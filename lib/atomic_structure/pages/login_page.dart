import 'package:flutter/material.dart';
import '../organisms/login_form.dart';
import '../templates/auth_template.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthTemplate(
      child: LoginForm(
        onLogin: () {
          print('Login clicked');
        },
      ),
    );
  }
}