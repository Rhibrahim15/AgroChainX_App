import 'package:flutter/material.dart';
import 'package:agrochainx_app/widgets/primary_button.dart';
// REMOVED: import 'package:agrochainx_app/generated/l10n.dart'; // This import is now removed
import 'package:agrochainx_app/screens/profile_setup_screen.dart'; // Will create this next

class CreatePasskeyScreen extends StatefulWidget {
  const CreatePasskeyScreen({super.key});

  @override
  State<CreatePasskeyScreen> createState() => _CreatePasskeyScreenState();
}

class _CreatePasskeyScreenState extends State<CreatePasskeyScreen> {
  bool _saveToiCloudKeychain = true; // Example state for the toggle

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
        actions: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF161B22),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: const Text( // Replaced '${S.of(context).step} 2 ${S.of(context).of} 2'
              'Step 2 of 2',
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
            Center(
              child: Image.asset(
                'assets/images/passkey_icon.png', // Ensure you have this asset
                width: 80,
                height: 80,
              ),
            ),
            const SizedBox(height: 24),
            const Text( // Replaced S.of(context).createPasskey
              'Create Passkey',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 28,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            const Text( // Replaced S.of(context).passkeyDescription
              'Passkeys are a modern, secure, and convenient way to sign in to your accounts. No more passwords to remember!',
              textAlign: TextAlign.center,
              style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 14),
            ),
            const SizedBox(height: 48),

            // --- Device Supports Passkeys ---
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF161B22),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.fingerprint, color: Color(0xFF1FBF75), size: 24),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text( // Replaced S.of(context).deviceSupportsPasskeys
                          'Device Supports Passkeys',
                          style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16),
                        ),
                        const Text( // Replaced S.of(context).recommendedForFastestSignIn
                          'Recommended for fastest sign-in',
                          style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // --- Where to Save ---
            const Text( // Replaced S.of(context).whereToSave
              'Where to Save',
              style: TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w500, color: Colors.white, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF161B22),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.cloud_queue, color: Color(0xFF8B949E), size: 24), // iCloud icon
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text( // Replaced S.of(context).saveToIcloudKeychain
                      'Save to iCloud Keychain',
                      style: const TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 16),
                    ),
                  ),
                  Switch(
                    value: _saveToiCloudKeychain,
                    onChanged: (bool value) {
                      setState(() {
                        _saveToiCloudKeychain = value;
                      });
                    },
                    activeColor: const Color(0xFF1FBF75),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // --- Recovery Email (Placeholder) ---
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF161B22),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.email_outlined, color: Color(0xFF8B949E), size: 24),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text( // Replaced S.of(context).recoveryEmail
                          'Recovery Email',
                          style: TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 16),
                        ),
                        const Text( // Replaced S.of(context).verified
                          'Verified',
                          style: TextStyle(fontFamily: 'Inter', color: Color(0xFF1FBF75), fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.check_circle_outline, color: Color(0xFF1FBF75), size: 24),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // --- Confirmation Hint ---
            const Text( // Replaced S.of(context).mayBeAskedToConfirm
              'You may be asked to confirm your identity with Face ID, Touch ID, or your device passcode.',
              textAlign: TextAlign.center,
              style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 12),
            ),
            const SizedBox(height: 32),

            // --- Primary Button ---
            PrimaryButton(
              title: 'Create Passkey', // Replaced S.of(context).createPasskey
              onPressed: () {
                // Navigate to Profile Setup Screen
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfileSetupScreen()),
                );
              },
            ),
            const SizedBox(height: 16),

            // --- Skip for now / Having trouble ---
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  onPressed: () {
                    // Skip to Profile Setup for now
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ProfileSetupScreen()),
                    );
                  },
                  child: const Text( // Replaced S.of(context).skipForNow
                    'Skip for now',
                    style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 14),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    print('Having trouble? tapped');
                  },
                  child: const Text( // Replaced S.of(context).havingTrouble
                    'Having trouble?',
                    style: TextStyle(fontFamily: 'Inter', color: Color(0xFF1FBF75), fontSize: 14),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.center,
              child: TextButton(
                onPressed: () {
                  print('Use password instead tapped');
                },
                child: const Text( // Replaced S.of(context).usePasswordInstead
                  'Use password instead',
                  style: TextStyle(fontFamily: 'Inter', color: Color(0xFF1FBF75), fontSize: 14),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}