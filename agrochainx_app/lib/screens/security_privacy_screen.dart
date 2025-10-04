import 'package:flutter/material.dart';
import 'package:agrochainx_app/widgets/setting_tile.dart'; // We'll create this widget next


class SecurityPrivacyScreen extends StatefulWidget {
  const SecurityPrivacyScreen({super.key});

  @override
  State<SecurityPrivacyScreen> createState() => _SecurityPrivacyScreenState();
}

class _SecurityPrivacyScreenState extends State<SecurityPrivacyScreen> {
  bool _isTwoFactorEnabled = false;
  bool _isBiometricEnabled = false;
  bool _isTransactionPinSet = false;
  bool _isPrivacyModeEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: const Text(
          'Security & Privacy',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Account Security',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            SettingTile(
              title: 'Change Password',
              icon: Icons.lock_outline,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Navigate to Change Password screen')),
                );
              },
            ),
            SettingTile(
              title: 'Two-Factor Authentication (2FA)',
              subtitle: _isTwoFactorEnabled ? 'Enabled' : 'Disabled',
              icon: Icons.verified_user_outlined,
              trailingWidget: Switch(
                value: _isTwoFactorEnabled,
                onChanged: (bool value) {
                  setState(() {
                    _isTwoFactorEnabled = value;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('2FA ${value ? 'Enabled' : 'Disabled'}')),
                  );
                },
                activeColor: const Color(0xFF1FBF75),
              ),
            ),
            SettingTile(
              title: 'Set Transaction PIN',
              subtitle: _isTransactionPinSet ? 'Set' : 'Not Set',
              icon: Icons.vpn_key_outlined,
              onTap: () {
                setState(() {
                  _isTransactionPinSet = !_isTransactionPinSet; // Toggle for demo
                });
                 ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(_isTransactionPinSet ? 'Transaction PIN Set' : 'Transaction PIN Removed')),
                );
              },
            ),
            SettingTile(
              title: 'Biometric Login',
              subtitle: _isBiometricEnabled ? 'Enabled' : 'Disabled',
              icon: Icons.fingerprint,
              trailingWidget: Switch(
                value: _isBiometricEnabled,
                onChanged: (bool value) {
                  setState(() {
                    _isBiometricEnabled = value;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Biometric Login ${value ? 'Enabled' : 'Disabled'}')),
                  );
                },
                activeColor: const Color(0xFF1FBF75),
              ),
            ),
            const SizedBox(height: 32),

            const Text(
              'Privacy Settings',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            SettingTile(
              title: 'Privacy Mode (Hide Balances)',
              subtitle: _isPrivacyModeEnabled ? 'On' : 'Off',
              icon: Icons.visibility_off_outlined,
              trailingWidget: Switch(
                value: _isPrivacyModeEnabled,
                onChanged: (bool value) {
                  setState(() {
                    _isPrivacyModeEnabled = value;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Privacy Mode ${value ? 'Enabled' : 'Disabled'}')),
                  );
                },
                activeColor: const Color(0xFF1FBF75),
              ),
            ),
            SettingTile(
              title: 'Manage Connected Devices',
              icon: Icons.devices_other_outlined,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Navigate to Connected Devices screen')),
                );
              },
            ),
            SettingTile(
              title: 'Export Data',
              icon: Icons.download_outlined,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Initiate data export')),
                );
              },
            ),
            const SizedBox(height: 32),

            // Wallet Specific Security (Crucial for crypto apps)
            const Text(
              'Wallet Security',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            SettingTile(
              title: 'Backup Seed Phrase',
              subtitle: 'Ensure your funds are safe',
              icon: Icons.security_outlined,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Navigate to Seed Phrase Backup flow')),
                );
              },
              iconColor: Colors.red.shade400, // Highlight as important
            ),
            SettingTile(
              title: 'Manage Wallet Connections (DApps)',
              icon: Icons.link,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Navigate to DApp Connection Manager')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}