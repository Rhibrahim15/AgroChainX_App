import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  // We define two "inputs" for our button:
  // 1. The text that will be displayed on it.
  final String title;
  // 2. The action to perform when it's tapped.
  final VoidCallback onPressed;

  // This is the constructor that requires the title and onPressed action.
  const PrimaryButton({
    super.key,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 327,
        height: 56,
        decoration: BoxDecoration(
          // Here we create the beautiful gradient using our brand colors.
          gradient: const LinearGradient(
            colors: [
              Color(0xFF1FBF75), // primary-green
              Color(0xFF12A0C7), // secondary-teal
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          // We give it the rounded corners from our Figma design.
          borderRadius: BorderRadius.circular(12),
        ),
        // This centers the text inside the container.
        child: Center(
          child: Text(
            title,
            style: const TextStyle(
              // Here we use our custom Poppins font for the button text.
              fontFamily: 'Poppins',
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}