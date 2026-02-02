import 'package:flutter/material.dart';
import '../atoms/app_text.dart';

class EmailInput extends StatelessWidget {
  final TextEditingController controller;

  const EmailInput({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppText('Email'),
        TextField(controller: controller),
      ],
    );
  }
}