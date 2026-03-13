import 'package:flutter/material.dart';
import 'package:tripmate_app/config/constants.dart';
import 'package:tripmate_app/widgets/trip_mate_logo.dart';
import '../home_screen.dart';
// Import 'login_screen.dart' to access the LoginScreen class and the mutable mockUsers map.
import 'login_screen.dart';

// Note: This file relies on 'login_screen.dart' declaring the mock user map as:
// `var mockUsers = { ... };` (public and mutable).

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Widget _buildGradientButton({required String text, required VoidCallback onPressed}) {
    return Container(
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [PrimaryGradientStart, PrimaryGradientEnd],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: PrimaryTextColor,
          ),
        ),
      ),
    );
  }

  void _onRegisterPressed(BuildContext context) {
    final fullName = _fullNameController.text.trim();
    final email = _emailController.text.trim().toLowerCase(); // Normalize email
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    // --- Validation Checks ---
    if (fullName.isEmpty || email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill out all fields.'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Error: Passwords do not match.'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    // Check if user already exists using the public 'mockUsers' variable
    if (mockUsers.containsKey(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('User with this email already exists. Please log in.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }


    // CRITICAL FIX: Add the new user to the public, mutable mock database
    mockUsers[email] = password;

    // Success message for registration
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Registration successful! Please log in with your new credentials.'),
        backgroundColor: PrimaryGradientStart,
      ),
    );

    // Navigate to LoginScreen
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppBackgroundColor,
      appBar: AppBar(
        title: const Text(''),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const TripMateLogo(
              width: 200,
              height: 80,
            ),
            const SizedBox(height: 30),

            // Registration Title
            const Text(
              'Register',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: PrimaryTextColor,
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 60),

            // Full Name Field (Attached Controller)
            TextFormField(
              controller: _fullNameController,
              decoration: const InputDecoration(
                hintText: 'Full Name',
                prefixIcon: Icon(Icons.badge_outlined, color: SecondaryTextColor),
              ),
              style: const TextStyle(color: PrimaryTextColor),
            ),
            const SizedBox(height: 20),

            // Username/Email Field
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                hintText: ' Email',
                prefixIcon: Icon(Icons.person_outline, color: SecondaryTextColor),
              ),
              style: const TextStyle(color: PrimaryTextColor),
            ),
            const SizedBox(height: 20),

            // New Password Field (Visibility Toggle)
            TextFormField(
              controller: _passwordController,
              obscureText: !_isPasswordVisible,
              decoration: InputDecoration(
                hintText: 'New Password',
                prefixIcon: const Icon(Icons.lock_outline, color: SecondaryTextColor),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                    color: SecondaryTextColor,
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                ),
              ),
              style: const TextStyle(color: PrimaryTextColor),
            ),
            const SizedBox(height: 20),

            // Confirm Password Field (Visibility Toggle)
            TextFormField(
              controller: _confirmPasswordController,
              obscureText: !_isConfirmPasswordVisible,
              decoration: InputDecoration(
                hintText: 'Confirm Password',
                prefixIcon: const Icon(Icons.lock_reset_outlined, color: SecondaryTextColor),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
                    color: SecondaryTextColor,
                  ),
                  onPressed: () {
                    setState(() {
                      _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                    });
                  },
                ),
              ),
              style: const TextStyle(color: PrimaryTextColor),
            ),
            const SizedBox(height: 40),

            // Register Button
            _buildGradientButton(
              text: 'Register',
              onPressed: () => _onRegisterPressed(context),
            ),
            const SizedBox(height: 50),

            // Already have an account?
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Already have an account? ",
                  style: TextStyle(color: SecondaryTextColor),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                    );
                  },
                  child: const Text(
                    'Login now',
                    style: TextStyle(
                      color: PrimaryGradientStart,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
