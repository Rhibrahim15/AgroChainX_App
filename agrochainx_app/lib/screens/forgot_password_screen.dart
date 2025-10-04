import 'package:flutter/material.dart';
import 'package:agrochainx_app/widgets/input_field.dart';
import 'package:agrochainx_app/widgets/primary_button.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _handleSendResetLink() {
    // TODO: Implement actual forgot password logic (e.g., API call to send email)
    print('Sending reset link to: ${_emailController.text}');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Reset link sent to ${_emailController.text} (functionality to be implemented)!')),
    );
    // Optionally, navigate back to login or to a "check your email" screen
    // Navigator.pop(context); // Go back to login
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Forgot Password',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 48),
            // --- App Icon (Optional, but good for branding) ---
            Center(
              child: Image.asset(
                'assets/images/logo.png', // Ensure this asset exists
                width: 70,
                height: 70,
              ),
            ),
            const SizedBox(height: 24),

            // --- Title & Description ---
            const Text(
              'Reset Your Password',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 28,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Enter your email address below, and we\'ll send you instructions to reset your password.',
              textAlign: TextAlign.center,
              style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 14),
            ),
            const SizedBox(height: 48),

            // --- Email Input Field ---
            InputField(
              controller: _emailController,
              placeholder: 'Email Address',
              keyboardType: TextInputType.emailAddress,
              prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFF8B949E)),
            ),
            const SizedBox(height: 32),

            // --- Send Reset Link Button ---
            PrimaryButton(
              title: 'Send Reset Link',
              onPressed: _handleSendResetLink,
            ),
            const SizedBox(height: 24),

            // --- Back to Login option ---
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.pop(context); // Go back to the previous screen (LoginScreen)
                },
                child: const Text(
                  'Back to Sign In',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color: Color(0xFF1FBF75),
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}