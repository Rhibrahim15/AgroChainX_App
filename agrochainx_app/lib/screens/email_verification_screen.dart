import 'package:flutter/material.dart';
import 'package:agrochainx_app/widgets/primary_button.dart';
// REMOVED: import 'package:agrochainx_app/generated/l10n.dart';
import 'package:agrochainx_app/screens/create_passkey_screen.dart'; // Will create this next

class EmailVerificationScreen extends StatefulWidget {
  final String email; // Email passed from SignUpScreen
  const EmailVerificationScreen({super.key, required this.email});

  @override
  State<EmailVerificationScreen> createState() => _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  final List<TextEditingController> _codeControllers = List.generate(6, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());
  int _secondsRemaining = 60; // For countdown
  late String _displayEmail;

  @override
  void initState() {
    super.initState();
    _displayEmail = _obfuscateEmail(widget.email);
    _startCountdown();
  }

  @override
  void dispose() {
    for (var controller in _codeControllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _startCountdown() {
    // Implement actual timer here later
    // For now, it's just a visual placeholder
  }

  String _obfuscateEmail(String email) {
    if (email.isEmpty || !email.contains('@')) return 'name@example.com';
    List<String> parts = email.split('@');
    String username = parts[0];
    String domain = parts[1];

    if (username.length > 2) {
      username = '${username.substring(0, 2)}***';
    } else {
      username = '***'; // Fallback for very short names
    }

    return '$username@$domain';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF161B22),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: const Text( // Replaced S.of(context).verifyEmail
              'Verify Email',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 12,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 48),
            const Text( // Replaced S.of(context).emailVerificationTitle
              'Email Verification',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 28,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            Text( // Replaced S.of(context).emailVerificationDescription.replaceFirst(...)
              'We sent a 6-digit verification code to $_displayEmail. The code expires in 10 minutes.',
              textAlign: TextAlign.center,
              style: const TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 14),
            ),
            const SizedBox(height: 48),

            // --- Code Input Fields ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(6, (index) {
                return SizedBox(
                  width: 40,
                  child: TextField(
                    controller: _codeControllers[index],
                    focusNode: _focusNodes[index],
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    maxLength: 1,
                    style: const TextStyle(fontFamily: 'Poppins', color: Colors.white, fontSize: 20),
                    decoration: InputDecoration(
                      counterText: '', // Hide default counter
                      filled: true,
                      fillColor: const Color(0xFF161B22).withOpacity(0.4),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFF1FBF75), width: 2),
                      ),
                    ),
                    onChanged: (value) {
                      if (value.isNotEmpty && index < 5) {
                        _focusNodes[index + 1].requestFocus();
                      } else if (value.isEmpty && index > 0) {
                        _focusNodes[index - 1].requestFocus();
                      }
                      // TODO: Implement verification logic when all fields are filled
                    },
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),

            // --- Countdown Timer ---
            Text( // Replaced '${S.of(context).codeInExpiresIn}00:$_secondsRemaining'
              'Code expires in 00:$_secondsRemaining', // Placeholder
              textAlign: TextAlign.center,
              style: const TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 14),
            ),
            const SizedBox(height: 32),

            // --- Action Buttons ---
            PrimaryButton(
              title: 'Resend', // Replaced S.of(context).resend
              onPressed: () {
                print('Resend code tapped');
              },
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () {
                print('Change email tapped');
                // You might want to navigate back to SignUpScreen here to allow email change
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFF1FBF75)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text( // Replaced S.of(context).changeEmail
                'Change Email',
                style: TextStyle(fontFamily: 'Inter', color: Color(0xFF1FBF75), fontSize: 16),
              ),
            ),
            const SizedBox(height: 32),

            // --- Help Section (Already hardcoded, no change needed here) ---
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.help_outline, color: Color(0xFF8B949E), size: 16),
                SizedBox(width: 8),
                Text('Why we verify', style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 12)),
              ],
            ),
            const SizedBox(height: 8),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.arrow_forward_ios, color: Color(0xFF8B949E), size: 16),
                SizedBox(width: 8),
                Text('Next up: Set up profile basics', style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 12)),
              ],
            ),
            const SizedBox(height: 32),

            // --- Verify & Continue Button ---
            PrimaryButton(
              title: 'Verify & Continue', // Replaced S.of(context).verifyAndContinue
              onPressed: () {
                // Navigate to Create Passkey Screen
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CreatePasskeyScreen()),
                );
              },
            ),
            const SizedBox(height: 16),
            const Text( // Replaced S.of(context).didntGetEmail
              "Didn't get the email?",
              textAlign: TextAlign.center,
              style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}