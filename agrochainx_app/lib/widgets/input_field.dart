import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // For TextInputFormatter

class InputField extends StatelessWidget {
  final String placeholder;
  final bool obscureText;
  final TextInputType keyboardType;
  final TextEditingController? controller; // ADDED THIS LINE
  final List<TextInputFormatter>? inputFormatters; // Optional: for formatters
  final Widget? suffixIcon; // Optional: for suffix icons like password visibility toggle
  final Widget? prefixIcon; // Optional: for prefix icons

  const InputField({
    super.key,
    required this.placeholder,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.controller, // ADDED THIS LINE
    this.inputFormatters,
    this.suffixIcon,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller, // USED THE CONTROLLER HERE
      obscureText: obscureText,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      style: const TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 16),
      decoration: InputDecoration(
        hintText: placeholder,
        hintStyle: const TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E)), // gray-500
        filled: true,
        fillColor: const Color(0xFF161B22).withOpacity(0.4), // base-darker-navy with opacity
        contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide.none, // No border
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(color: Color(0xFF1FBF75), width: 2.0), // Accent border on focus
        ),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
      ),
    );
  }
}