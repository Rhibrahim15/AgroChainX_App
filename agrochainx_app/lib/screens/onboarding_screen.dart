import 'package:flutter/material.dart';
import 'package:agrochainx_app/screens/auth/login_screen.dart'; // We'll create these next
import 'package:agrochainx_app/screens/auth/signup_screen.dart';


class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _onboardingPages = [
    {
      'image': 'assets/images/onboarding1.png',
      'title': 'Revolutionize Agriculture',
      'description': 'Connect farmers, buyers, and innovators on a transparent blockchain network.',
    },
    {
      'image': 'assets/images/onboarding2.png',
      'title': 'AI-Powered Farming',
      'description': 'Get intelligent insights, crop health analysis, and market predictions with Agrobot.',
    },
    {
      'image': 'assets/images/onboarding3.png',
      'title': 'Secure Digital Wallet',
      'description': 'Manage your AGROX tokens and fiat securely with easy transactions.',
    },
    {
      'image': 'assets/images/onboarding4.png',
      'title': 'Transparent Marketplace',
      'description': 'Buy and sell agricultural commodities directly, ensuring fair prices and traceability.',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _onboardingPages.length,
              onPageChanged: _onPageChanged,
              itemBuilder: (context, index) {
                final page = _onboardingPages[index];
                return Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Using a SizedBox to give the image consistent height
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.4,
                        child: Image.asset(
                          page['image']!,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.broken_image, color: Colors.white54, size: 100);
                          },
                        ),
                      ),
                      const SizedBox(height: 40),
                      Text(
                        page['title']!,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        page['description']!,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontFamily: 'Inter',
                              color: const Color(0xFF8B949E),
                              height: 1.5,
                            ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 24.0, left: 24.0, right: 24.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _onboardingPages.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4.0),
                      height: 8.0,
                      width: _currentPage == index ? 24.0 : 8.0,
                      decoration: BoxDecoration(
                        color: _currentPage == index ? const Color(0xFF1FBF75) : const Color(0xFF8B949E),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1FBF75),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Login',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const SignupScreen()),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF1FBF75), width: 2),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Sign Up',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1FBF75),
                      ),
                    ),
                  ),
                ),
                if (_currentPage < _onboardingPages.length - 1)
                  TextButton(
                    onPressed: () {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeIn,
                      );
                    },
                    child: const Text(
                      'Next',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: Color(0xFF8B949E),
                        fontSize: 16,
                      ),
                    ),
                  ),
                 if (_currentPage == _onboardingPages.length - 1)
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginScreen()), // Skip to login if on last page
                      );
                    },
                    child: const Text(
                      'Skip', // Or 'Done'
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: Color(0xFF8B949E),
                        fontSize: 16,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}