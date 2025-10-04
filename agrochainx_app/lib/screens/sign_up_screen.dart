import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart'; // Needed for TapGestureRecognizer
import 'package:agrochainx_app/widgets/input_field.dart';
import 'package:agrochainx_app/widgets/primary_button.dart';
import 'package:agrochainx_app/screens/login_screen.dart';
// REMOVED: import 'package:agrochainx_app/generated/l10n.dart'; // This import is now removed
import 'package:agrochainx_app/screens/email_verification_screen.dart'; // Will create this next

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  String? _selectedCountry;
  final List<String> _countries = ['Nigeria', 'Ghana', 'Kenya', 'South Africa', 'Other'];

  // Add TextEditingControllers for input fields
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _referralCodeController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _referralCodeController.dispose();
    super.dispose();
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
              const SizedBox(height: 24),
              // --- Top Bar (Step 1 of 2) ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF161B22),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: const Text( // Replaced '${S.of(context).step} 1 ${S.of(context).of} 2'
                      'Step 1 of 2',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // --- App Icon & Title ---
              Center(
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 60,
                  height: 60,
                ),
              ),
              const SizedBox(height: 16),
              const Center(
                child: Text( // Replaced S.of(context).appTitle
                  'AgroChainX',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // --- Description ---
              const Text( // Replaced S.of(context).registerOnAgroChainXDescription
                'Create your account to start trading.',
                textAlign: TextAlign.center,
                style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 14),
              ),
              const SizedBox(height: 32),

              // --- Input Fields ---
              InputField(
                controller: _fullNameController,
                placeholder: 'Full Name', // Replaced S.of(context).fullNamePlaceholder
              ),
              const SizedBox(height: 16),
              InputField(
                controller: _emailController,
                placeholder: 'Email Address', // Replaced S.of(context).emailAddressPlaceholder
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              InputField(
                controller: _passwordController,
                placeholder: 'Password', // Replaced S.of(context).passwordPlaceholder
                obscureText: true,
              ),
              const SizedBox(height: 16),
              InputField(
                controller: _confirmPasswordController,
                placeholder: 'Re-enter Password', // Replaced S.of(context).reEnterPasswordPlaceholder
                obscureText: true,
              ),
              const SizedBox(height: 16),

              // --- Country Dropdown ---
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                decoration: BoxDecoration(
                  color: const Color(0xFF161B22).withOpacity(0.4),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.1),
                    width: 1,
                  ),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: _selectedCountry,
                    hint: const Text( // Replaced S.of(context).selectCountry
                      'Select Country',
                      style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E)),
                    ),
                    icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                    dropdownColor: const Color(0xFF161B22),
                    style: const TextStyle(fontFamily: 'Inter', color: Colors.white, fontSize: 16),
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedCountry = newValue;
                      });
                    },
                    items: _countries.map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              InputField(
                controller: _referralCodeController,
                placeholder: 'Referral Code (Optional)', // Replaced S.of(context).referralOptionalPlaceholder
              ),
              const SizedBox(height: 32),

              // --- Terms and Privacy ---
              Align(
                alignment: Alignment.center,
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: const TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E), fontSize: 12),
                    children: [
                      const TextSpan(text: 'By continuing you agree with our '), // Replaced S.of(context).byContinuingYouAgreeWithOur
                      TextSpan(
                        text: 'Terms', // Replaced S.of(context).terms
                        style: const TextStyle(color: Color(0xFF1FBF75)),
                        recognizer: TapGestureRecognizer()..onTap = () { print('Terms tapped'); },
                      ),
                      const TextSpan(text: ' and '), // Replaced ' ${S.of(context).and} '
                      TextSpan(
                        text: 'Privacy', // Replaced S.of(context).privacy
                        style: const TextStyle(color: Color(0xFF1FBF75)),
                        recognizer: TapGestureRecognizer()..onTap = () { print('Privacy tapped'); },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // --- Create Account Button ---
              PrimaryButton(
                title: 'Create Account', // Replaced S.of(context).createAccount
                onPressed: () {
                  // Navigate to Email Verification Screen, passing the email
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EmailVerificationScreen(
                        email: _emailController.text, // Pass the email to the next screen
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),

              // --- "Log In" link for existing users ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text( // Replaced S.of(context).alreadyHaveAccount
                    'Already have an account?',
                    style: TextStyle(fontFamily: 'Inter', color: Color(0xFF8B949E)),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginScreen()),
                      );
                    },
                    child: const Text( // Replaced S.of(context).signIn
                      'Sign In',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1FBF75),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}