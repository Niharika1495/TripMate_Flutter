import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'register_screen.dart';
import 'package:tripmate_app/config/constants.dart';
import 'package:tripmate_app/widgets/trip_mate_logo.dart';

class AuthChoiceScreen extends StatefulWidget {
  const AuthChoiceScreen({super.key});

  @override
  State<AuthChoiceScreen> createState() => _AuthChoiceScreenState();
}

class _AuthChoiceScreenState extends State<AuthChoiceScreen> {
  // Animation controllers for staggered animation
  double _logoOpacity = 0.0;
  double _welcomeOpacity = 0.0;
  double _loginOpacity = 0.0;
  double _registerOpacity = 0.0;

  Offset _logoOffset = const Offset(0, -0.3);
  Offset _welcomeOffset = const Offset(0, -0.3);
  Offset _loginOffset = const Offset(0, 0.3);
  Offset _registerOffset = const Offset(0, 0.3);

  @override
  void initState() {
    super.initState();
    _runAnimations();
  }

  void _runAnimations() async {
    await Future.delayed(const Duration(milliseconds: 300));
    setState(() {
      _logoOpacity = 1.0;
      _logoOffset = Offset.zero;
    });
    await Future.delayed(const Duration(milliseconds: 300));
    setState(() {
      _welcomeOpacity = 1.0;
      _welcomeOffset = Offset.zero;
    });
    await Future.delayed(const Duration(milliseconds: 300));
    setState(() {
      _loginOpacity = 1.0;
      _loginOffset = Offset.zero;
    });
    await Future.delayed(const Duration(milliseconds: 200));
    setState(() {
      _registerOpacity = 1.0;
      _registerOffset = Offset.zero;
    });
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
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: PrimaryTextColor),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppBackgroundColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo with fade + slide animation
              AnimatedOpacity(
                opacity: _logoOpacity,
                duration: const Duration(milliseconds: 600),
                child: AnimatedSlide(
                  offset: _logoOffset,
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeOut,
                  child: const TripMateLogo(width: 300, height: 120),
                ),
              ),
              const SizedBox(height: 50),

              // Welcome text with fade + slide animation
              AnimatedOpacity(
                opacity: _welcomeOpacity,
                duration: const Duration(milliseconds: 600),
                child: AnimatedSlide(
                  offset: _welcomeOffset,
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeOut,
                  child: const Text(
                    'Welcome',
                    style: TextStyle(color: PrimaryTextColor, fontSize: 38, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 80),

              // Login button with fade + slide animation
              AnimatedOpacity(
                opacity: _loginOpacity,
                duration: const Duration(milliseconds: 600),
                child: AnimatedSlide(
                  offset: _loginOffset,
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeOut,
                  child: _buildGradientButton(
                    text: 'Login',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginScreen()),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Register button with fade + slide animation
              AnimatedOpacity(
                opacity: _registerOpacity,
                duration: const Duration(milliseconds: 600),
                child: AnimatedSlide(
                  offset: _registerOffset,
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeOut,
                  child: SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const RegistrationScreen()),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: PrimaryTextColor, width: 2),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      child: const Text(
                        'Register',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: PrimaryTextColor),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
