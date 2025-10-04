import 'package:flutter/material.dart';
// REMOVED: import 'package:agrochainx_app/generated/l10n.dart'; // Import localization

class ProfileSetupScreen extends StatelessWidget {
  const ProfileSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        title: const Text('Set up your Profile', style: TextStyle(color: Colors.white)), // Replaced S.of(context).setUpYourProfile
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: const Center(
        child: Text(
          'Set up your Profile', // Replaced S.of(context).setUpYourProfile
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
      ),
    );
  }
}