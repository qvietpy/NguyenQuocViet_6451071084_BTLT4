import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? errorText;
  final Widget? suffixIcon;
  final ValueChanged<String>? onChanged;
  final FocusNode? focusNode;
  final bool isLabelRed;

  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.errorText,
    this.suffixIcon,
    this.onChanged,
    this.focusNode,
    this.isLabelRed = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasError = errorText != null && errorText!.isNotEmpty;

    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      onChanged: onChanged,
      focusNode: focusNode,
      cursorColor: const Color(0xFF5A86A8),
      style: const TextStyle(
        fontSize: 18,
        color: Color(0xFF222222),
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          fontSize: 16,
          color: isLabelRed
              ? const Color(0xFFB14B4B)
              : const Color(0xFF5E5E5E),
          fontWeight: isLabelRed ? FontWeight.w600 : FontWeight.w400,
        ),
        floatingLabelStyle: TextStyle(
          color: hasError
              ? const Color(0xFFB14B4B)
              : const Color(0xFF5A86A8),
        ),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(
            color: Color(0xFFC7C7C7),
            width: 1.2,
          ),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(
            color: Color(0xFF5A86A8),
            width: 2,
          ),
        ),
        errorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(
            color: Color(0xFFB14B4B),
            width: 2,
          ),
        ),
        focusedErrorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(
            color: Color(0xFFB14B4B),
            width: 2,
          ),
        ),
        errorText: errorText,
        errorStyle: const TextStyle(
          color: Color(0xFFB14B4B),
          fontSize: 13,
          height: 1.2,
        ),
        suffixIcon: suffixIcon,
      ),
    );
  }
}