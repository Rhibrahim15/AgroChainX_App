import 'package:flutter/material.dart';
import 'package:agrochainx_app/widgets/setting_tile.dart'; // Reusing our custom tile
import 'package:agrochainx_app/screens/security_privacy_screen.dart'; // Link to existing
import 'package:agrochainx_app/screens/help_support_screen.dart';     // Link to existing

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _selectedLanguage = 'English';
  bool _notificationsEnabled = true;
  String _selectedTheme = 'System Default'; // 'System Default', 'Light', 'Dark'

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: const Text(
          'Settings',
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
              'Account',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            SettingTile(
              title: 'Edit Profile',
              icon: Icons.person_outline,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Navigate to Edit Profile screen')),
                );
              },
            ),
            SettingTile(
              title: 'Security & Privacy',
              icon: Icons.security_outlined,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SecurityPrivacyScreen()),
                );
              },
            ),
            const SizedBox(height: 32),

            const Text(
              'App Preferences',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            SettingTile(
              title: 'Notifications',
              subtitle: _notificationsEnabled ? 'On' : 'Off',
              icon: Icons.notifications_none,
              trailingWidget: Switch(
                value: _notificationsEnabled,
                onChanged: (bool value) {
                  setState(() {
                    _notificationsEnabled = value;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Notifications ${value ? 'Enabled' : 'Disabled'}')),
                  );
                },
                activeColor: const Color(0xFF1FBF75),
              ),
            ),
            SettingTile(
              title: 'Language',
              subtitle: _selectedLanguage,
              icon: Icons.language,
              onTap: () {
                _showLanguagePicker(context);
              },
            ),
            SettingTile(
              title: 'Theme',
              subtitle: _selectedTheme,
              icon: Icons.color_lens_outlined,
              onTap: () {
                _showThemePicker(context);
              },
            ),
            const SizedBox(height: 32),

            const Text(
              'Support & Information',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            SettingTile(
              title: 'Help & Support',
              icon: Icons.help_outline,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HelpSupportScreen()),
                );
              },
            ),
            SettingTile(
              title: 'About AgrochainX',
              icon: Icons.info_outline,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Navigate to About screen')),
                );
              },
            ),
            SettingTile(
              title: 'Legal & Policies',
              icon: Icons.policy_outlined,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Navigate to Legal & Policies')),
                );
              },
            ),
            const SizedBox(height: 32),

            SettingTile(
              title: 'Logout',
              icon: Icons.logout,
              iconColor: Colors.red.shade400,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Logging out...')),
                );
                // TODO: Implement actual logout logic
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguagePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF161B22),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select Language',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
              ),
              const SizedBox(height: 16),
              _buildLanguageOption('English'),
              _buildLanguageOption('Spanish'),
              _buildLanguageOption('French'),
              _buildLanguageOption('Hindi'),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLanguageOption(String language) {
    return ListTile(
      title: Text(
        language,
        style: TextStyle(
          fontFamily: 'Inter',
          color: _selectedLanguage == language ? const Color(0xFF1FBF75) : Colors.white,
          fontWeight: _selectedLanguage == language ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: _selectedLanguage == language ? const Icon(Icons.check, color: Color(0xFF1FBF75)) : null,
      onTap: () {
        setState(() {
          _selectedLanguage = language;
        });
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Language set to $language')),
        );
      },
    );
  }

  void _showThemePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF161B22),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select Theme',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
              ),
              const SizedBox(height: 16),
              _buildThemeOption('System Default'),
              _buildThemeOption('Light'),
              _buildThemeOption('Dark'),
            ],
          ),
        );
      },
    );
  }

  Widget _buildThemeOption(String theme) {
    return ListTile(
      title: Text(
        theme,
        style: TextStyle(
          fontFamily: 'Inter',
          color: _selectedTheme == theme ? const Color(0xFF1FBF75) : Colors.white,
          fontWeight: _selectedTheme == theme ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: _selectedTheme == theme ? const Icon(Icons.check, color: Color(0xFF1FBF75)) : null,
      onTap: () {
        setState(() {
          _selectedTheme = theme;
        });
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Theme set to $theme')),
        );
        // TODO: Implement actual theme change logic
      },
    );
  }
}