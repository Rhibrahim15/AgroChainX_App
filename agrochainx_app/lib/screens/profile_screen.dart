import 'package:flutter/material.dart';
import 'package:agrochainx_app/widgets/setting_tile.dart'; // Import the new SettingTile
import 'package:agrochainx_app/screens/security_privacy_screen.dart'; // Import the new SecurityPrivacyScreen
import 'package:agrochainx_app/screens/order_history_screen.dart'; // Also add Order History here if not on Dashboard
import 'package:agrochainx_app/screens/help_support_screen.dart'; // Import the new HelpSupportScreen
import 'package:agrochainx_app/screens/settings_screen.dart'; // Import the new SettingsScreen

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1117),
        elevation: 0,
        title: const Text(
          'Profile',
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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/avatar.png'), // Placeholder for user avatar
              backgroundColor: Colors.white10,
            ),
            const SizedBox(height: 16),
            const Text(
              'John Doe', // Replace with dynamic user name
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 28,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'johndoe@example.com', // Replace with dynamic user email
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,
                color: Color(0xFF8B949E),
              ),
            ),
            const SizedBox(height: 32),

            // --- Account Settings ---
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Account Settings',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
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
              title: 'My Orders',
              icon: Icons.receipt_long,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const OrderHistoryScreen()),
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
            SettingTile(
              title: 'Notifications',
              icon: Icons.notifications_none,
              onTap: () {
                // Assuming you have a NotificationScreen
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Navigate to Notification Settings')),
                );
              },
            ),
            const SizedBox(height: 32),

            // --- General Settings ---
            // --- Account Settings ---
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Account Settings',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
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
              title: 'My Orders',
              icon: Icons.receipt_long,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const OrderHistoryScreen()),
                );
              },
            ),
            // NEW: Link to the main SettingsScreen, which will contain Security & Privacy, and Notifications
            SettingTile(
              title: 'Settings', // Combined settings
              icon: Icons.settings_outlined,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SettingsScreen()),
                );
              },
            ),
             Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Account Settings',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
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
              title: 'My Orders',
              icon: Icons.receipt_long,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const OrderHistoryScreen()),
                );
              },
            ),
            // NEW: Rewards Screen entry
            SettingTile(
              title: 'My Rewards',
              icon: Icons.emoji_events_outlined,
              iconColor: Colors.amber, // Highlight rewards with a golden color
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RewardsScreen()),
                );
              },
            ),
            SettingTile(
              title: 'Settings', // Combined settings
              icon: Icons.settings_outlined,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SettingsScreen()),
                );
              },
            ),
            const SizedBox(height: 32),
            // REMOVE the direct Security & Privacy, Notifications, and Help & Support tiles from here
            // SettingTile(
            //   title: 'Security & Privacy',
            //   icon: Icons.security_outlined,
            //   onTap: () { /* ... */ },
            // ),
            // SettingTile(
            //   title: 'Notifications',
            //   icon: Icons.notifications_none,
            //   onTap: () { /* ... */ },
            // ),
            const SizedBox(height: 32),

            // --- General Settings (Remove this section if moving Help & Support to main SettingsScreen) ---
            // If you keep it, ensure Help & Support also navigates to the main SettingsScreen.
            // For a cleaner approach, let's move Help & Support into the new SettingsScreen.
            /*
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'General Settings',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
              ),
            ),
            const SizedBox(height: 16),
            SettingTile(
              title: 'Help & Support',
              icon: Icons.help_outline,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HelpSupportScreen()), // Now accessed via SettingsScreen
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
            */
            // End of General Settings section if moved

            // The About AgrochainX could remain here or be moved into the main SettingsScreen as well.
            // For this iteration, let's move "About AgrochainX" to the main SettingsScreen for consistency.
            SettingTile( // Keep the Logout Tile
              title: 'Logout',
              icon: Icons.logout,
              iconColor: Colors.red.shade400,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Logging out...')),
                );
                // TODO: Implement actual logout logic (clear user session, navigate to login)
              },
            ),
          ],
        ),
      ),
    );
  }
}