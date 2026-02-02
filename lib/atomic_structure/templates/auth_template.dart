import 'package:flutter/material.dart';

class AuthTemplate extends StatelessWidget {
  final Widget child;

  const AuthTemplate({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: child,
        ),
      ),
    );
  }
}