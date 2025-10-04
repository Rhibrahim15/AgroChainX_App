import 'package:flutter/material.dart';
import 'package:agrochainx_app/screens/home_screen.dart';
import 'package:agrochainx_app/screens/explore_screen.dart'; // New ExploreScreen
import 'package:agrochainx_app/screens/agrobot_screen.dart';   // New AgrobotScreen
import 'package:agrochainx_app/screens/profile_screen.dart'; // Existing ProfileScreen

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  // Update the list of screens to match the new bottom navigation
  final List<Widget> _screens = [
    const HomeScreen(),
    const ExploreScreen(), // Replaces Marketplace/Wallet directly
    const AgrobotScreen(), // New Agrobot tab
    const ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Colors.white10, width: 0.5)),
          color: Color(0xFF0D1117), // Same as background for a seamless look
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent, // Make it transparent so the container's color shows
          type: BottomNavigationBarType.fixed, // Fixed items, no shifting
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: const Color(0xFF1FBF75), // Green accent for selected
          unselectedItemColor: const Color(0xFF8B949E), // Grey for unselected
          selectedLabelStyle: const TextStyle(fontFamily: 'Inter', fontSize: 12),
          unselectedLabelStyle: const TextStyle(fontFamily: 'Inter', fontSize: 11),
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.travel_explore_outlined), // Changed icon for Explore
              activeIcon: Icon(Icons.travel_explore),
              label: 'Explore', // New label
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.psychology_outlined), // Icon for Agrobot
              activeIcon: Icon(Icons.psychology),
              label: 'Agrobot', // New label
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
      // Remove the floating action button from Dashboard, as 'My Orders' is in ProfileScreen now
      floatingActionButton: null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}