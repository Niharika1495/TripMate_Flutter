import 'package:flutter/material.dart';
import 'package:tripmate_app/config/constants.dart';
import 'package:tripmate_app/widgets/trip_mate_logo.dart';
import '../home_screen.dart';
import 'register_screen.dart';

// --- Mock User Data ---
var mockUsers = {
  'user@example.com': 'password123',
  'traveler@app.com': 'securepass',
  'test@user.com': '123456',
};

// --- Mock Name Retrieval ---
String _getMockUserName(String email) {
  final lowerEmail = email.toLowerCase();
  if (lowerEmail == 'test@user.com') return 'Test User';
  if (lowerEmail == 'user@example.com') return 'App User';
  if (lowerEmail == 'traveler@app.com') return 'Seasoned Traveler';
  if (mockUsers.containsKey(lowerEmail)) return lowerEmail.split('@')[0];
  return 'Guest';
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  // Animation state variables
  double _logoOpacity = 0, _titleOpacity = 0, _emailOpacity = 0, _passwordOpacity = 0, _loginButtonOpacity = 0, _bottomRowOpacity = 0;
  Offset _logoOffset = const Offset(0, -0.3);
  Offset _titleOffset = const Offset(0, -0.3);
  Offset _emailOffset = const Offset(0, 0.3);
  Offset _passwordOffset = const Offset(0, 0.3);
  Offset _loginButtonOffset = const Offset(0, 0.3);
  Offset _bottomRowOffset = const Offset(0, 0.3);

  @override
  void initState() {
    super.initState();
    _runAnimations();
  }

  void _runAnimations() async {
    await Future.delayed(const Duration(milliseconds: 200));
    setState(() {
      _logoOpacity = 1.0;
      _logoOffset = Offset.zero;
    });
    await Future.delayed(const Duration(milliseconds: 200));
    setState(() {
      _titleOpacity = 1.0;
      _titleOffset = Offset.zero;
    });
    await Future.delayed(const Duration(milliseconds: 200));
    setState(() {
      _emailOpacity = 1.0;
      _emailOffset = Offset.zero;
    });
    await Future.delayed(const Duration(milliseconds: 150));
    setState(() {
      _passwordOpacity = 1.0;
      _passwordOffset = Offset.zero;
    });
    await Future.delayed(const Duration(milliseconds: 150));
    setState(() {
      _loginButtonOpacity = 1.0;
      _loginButtonOffset = Offset.zero;
    });
    await Future.delayed(const Duration(milliseconds: 150));
    setState(() {
      _bottomRowOpacity = 1.0;
      _bottomRowOffset = Offset.zero;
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

  void _onLoginPressed(BuildContext context) {
    final emailInput = _emailController.text.trim();
    final password = _passwordController.text;
    final lookupEmail = emailInput.toLowerCase();

    if (emailInput.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter both email and password.'), backgroundColor: Colors.orange),
      );
      return;
    }

    final storedPassword = mockUsers[lookupEmail];
    if (storedPassword != null && storedPassword == password) {
      final userName = _getMockUserName(lookupEmail);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomeScreen(userName: userName, userEmail: lookupEmail),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid email or password. Try test@user.com/123456'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppBackgroundColor,
      appBar: AppBar(title: const Text(''), backgroundColor: Colors.transparent, elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Logo
            AnimatedOpacity(
              opacity: _logoOpacity,
              duration: const Duration(milliseconds: 600),
              child: AnimatedSlide(
                offset: _logoOffset,
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOut,
                child: const TripMateLogo(width: 200, height: 80),
              ),
            ),
            const SizedBox(height: 30),

            // Login Title
            AnimatedOpacity(
              opacity: _titleOpacity,
              duration: const Duration(milliseconds: 600),
              child: AnimatedSlide(
                offset: _titleOffset,
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOut,
                child: const Text(
                  'Login',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: PrimaryTextColor, fontSize: 34, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 60),

            // Email Field
            AnimatedOpacity(
              opacity: _emailOpacity,
              duration: const Duration(milliseconds: 600),
              child: AnimatedSlide(
                offset: _emailOffset,
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOut,
                child: TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: 'Email',
                    prefixIcon: Icon(Icons.person_outline, color: SecondaryTextColor),
                  ),
                  style: const TextStyle(color: PrimaryTextColor),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Password Field
            AnimatedOpacity(
              opacity: _passwordOpacity,
              duration: const Duration(milliseconds: 600),
              child: AnimatedSlide(
                offset: _passwordOffset,
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOut,
                child: TextFormField(
                  controller: _passwordController,
                  obscureText: !_isPasswordVisible,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline, color: SecondaryTextColor),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                        color: SecondaryTextColor,
                      ),
                      onPressed: () {
                        setState(() => _isPasswordVisible = !_isPasswordVisible);
                      },
                    ),
                  ),
                  style: const TextStyle(color: PrimaryTextColor),
                ),
              ),
            ),
            const SizedBox(height: 10),

            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: const Text('Forgot Password?', style: TextStyle(color: SecondaryTextColor)),
              ),
            ),
            const SizedBox(height: 40),

            // Login Button
            AnimatedOpacity(
              opacity: _loginButtonOpacity,
              duration: const Duration(milliseconds: 600),
              child: AnimatedSlide(
                offset: _loginButtonOffset,
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOut,
                child: _buildGradientButton(text: 'Login', onPressed: () => _onLoginPressed(context)),
              ),
            ),
            const SizedBox(height: 50),

            // Register Row
            AnimatedOpacity(
              opacity: _bottomRowOpacity,
              duration: const Duration(milliseconds: 600),
              child: AnimatedSlide(
                offset: _bottomRowOffset,
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOut,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account? ", style: TextStyle(color: SecondaryTextColor)),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const RegistrationScreen()),
                        );
                      },
                      child: const Text(
                        'Register now',
                        style: TextStyle(color: PrimaryGradientStart, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
