import 'package:flutter/material.dart';
import '../widget/registration_form_widget.dart';

class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Đăng Ký Tài Khoản - 6451071084'),
        backgroundColor: const Color(0xFF2D424A),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: const RegistrationFormWidget(),
    );
  }
}