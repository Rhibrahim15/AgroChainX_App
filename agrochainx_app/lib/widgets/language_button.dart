import 'package:flutter/material.dart';

class LanguageButton extends StatelessWidget {
  final String language;
  const LanguageButton({super.key, required this.language});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 327,
      height: 64,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF161B22).withOpacity(0.4), // surface-dark at 40%
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF8B949E).withOpacity(0.3), // text-gray at 30%
          width: 1,
        ),
      ),
      child: Center(
        child: Text(
          language,
          style: const TextStyle(
            fontFamily: 'Inter',
            color: Colors.white,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}