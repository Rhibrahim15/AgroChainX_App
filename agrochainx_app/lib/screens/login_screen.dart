import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart'; // Needed for TapGestureRecognizer
import 'package:agrochainx_app/widgets/input_field.dart';
import 'package:agrochainx_app/widgets/primary_button.dart';
import 'package:agrochainx_app/screens/sign_up_screen.dart';
import 'package:agrochainx_app/screens/forgot_password_screen.dart'; // Add this line
// import 'package:agrochainx_app/screens/dashboard_screen.dart'; // Assuming a dashboard after login

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscureTextPassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleSignIn() {
    // TODO: Implement actual sign-in logic here (e.g., API call)
    print('Attempting to sign in with email: ${_emailController.text}');
    // For now, let's navigate to a placeholder screen or dashboard
    // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const DashboardScreen()));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Sign In functionality to be implemented!')),
    );
  }

  void _handleWalletLogin() {
    // TODO: Implement wallet login logic
    print('Log in with Wallet tapped');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Wallet Login functionality to be implemented!')),
    );
  }

  void _handlePasskeyLogin() {
    // TODO: Implement passkey login logic
    print('Log in with Passkey tapped');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Passkey Login functionality to be implemented!')),
    );
  }

  void _handleForgotPassword() {
    // TODO: Navigate to Forgot Password screen
    print('Forgot Password tapped');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Forgot Password functionality to be implemented!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117), // base-navy
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 64), // More space at the top

              // --- App Icon & Title ---
              Center(
                child: Image.asset(
                  'assets/images/logo.png', // Ensure this asset exists
                  width: 80,
                  height: 80,
                ),
              ),
              const SizedBox(height: 24),
              const Center(
                child: Text(
                  'Welcome Back to AgroChainX',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.bold,
                    fontSize: 28,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Sign in to your account to continue',
                textAlign: TextAlign.center,
                style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 14),
              ),
              const SizedBox(height: 48),

              // --- Email & Password Inputs ---
              InputField(
                controller: _emailController,
                placeholder: 'Email Address',
                keyboardType: TextInputType.emailAddress,
                prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFF8B949E)),
              ),
              const SizedBox(height: 16),
              InputField(
                controller: _passwordController,
                placeholder: 'Password',
                obscureText: _obscureTextPassword,
                prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF8B949E)),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscureTextPassword ? Icons.visibility_off : Icons.visibility,
                    color: const Color(0xFF8B949E),
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureTextPassword = !_obscureTextPassword;
                    });
                  },
                ),
              ),
              const SizedBox(height: 16),

              // --- Forgot Password ---
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ForgotPasswordScreen()),
                    );
                  },
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      color: Color(0xFF1FBF75),
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // --- Sign In Button ---
              PrimaryButton(
                title: 'Sign In',
                onPressed: _handleSignIn,
              ),
              const SizedBox(height: 32),

              // --- OR Divider ---
              const Row(
                children: [
                  Expanded(child: Divider(color: Color(0xFF8B949E))),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      'OR',
                      style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 12),
                    ),
                  ),
                  Expanded(child: Divider(color: Color(0xFF8B949E))),
                ],
              ),
              const SizedBox(height: 32),

              // --- Log in with Wallet Button ---
              OutlinedButton(
                onPressed: _handleWalletLogin,
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF1FBF75)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/wallet_icon.png', height: 24), // Placeholder, add your wallet icon
                    const SizedBox(width: 12),
                    const Text(
                      'Log in with Wallet',
                      style: TextStyle(fontFamily: 'Inter', color: Color(0xFF1FBF75), fontSize: 16),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // --- Log in with Passkey Button ---
              OutlinedButton(
                onPressed: _handlePasskeyLogin,
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF1FBF75)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/passkey_icon.png', height: 24), // Ensure this asset exists
                    const SizedBox(width: 12),
                    const Text(
                      'Log in with Passkey',
                      style: TextStyle(fontFamily: 'Inter', color: Color(0xFF1FBF75), fontSize: 16),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // --- Don't have an account? Sign Up ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account?",
                    style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E)),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SignUpScreen()),
                      );
                    },
                    child: const Text(
                      'Sign Up',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1FBF75),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16), // Padding at the bottom
            ],
          ),
        ),
      ),
    );
  }
}