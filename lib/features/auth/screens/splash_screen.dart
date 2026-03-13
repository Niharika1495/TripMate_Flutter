import 'package:flutter/material.dart';
import 'package:tripmate_app/config/constants.dart';
import 'auth_choice_screen.dart';
import 'package:tripmate_app/widgets/trip_mate_logo.dart'; // Your custom widget

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  void _navigateToNextScreen() async {
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const AuthChoiceScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppBackgroundColor, // Assuming this is defined in constants.dart
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[

            // ✅ REPLACED: Use the single TripMateLogo widget here.
            // This widget contains the icon, name, and tagline.
            TripMateLogo(
              // You can optionally adjust the size for the splash screen
              width: 250,
              height: 100,
            ),

            // ❌ Removed the old Icon, Text, and Subtitle code:
            /*
            Icon(
              AppLogoIcon,
              size: 80,
              color: PrimaryGradientStart,
            ),
            SizedBox(height: 20),
            Text(
              'TripMate',
              style: TextStyle(
                color: PrimaryTextColor,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Explore. Discover. Connect.',
              style: TextStyle(
                color: SecondaryTextColor,
                fontSize: 16,
              ),
            ),
            */

            SizedBox(height: 50),

            // --- Loading Indicator ---
            SizedBox(
              width: 150,
              child: LinearProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(PrimaryGradientEnd), // Assuming PrimaryGradientEnd is defined
                backgroundColor: Colors.white10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}