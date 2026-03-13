import 'package:flutter/material.dart';
import 'config/constants.dart';
import 'features/auth/screens/splash_screen.dart';

void main() {
  runApp(const TripMateApp());
}

class TripMateApp extends StatelessWidget {
  const TripMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TripMate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppBackgroundColor,
        colorScheme: const ColorScheme.dark().copyWith(
          primary: PrimaryGradientStart,
          surface: AppBackgroundColor,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppBackgroundColor,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: PrimaryTextColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: PrimaryTextColor),
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
              color: PrimaryTextColor, fontSize: 32, fontWeight: FontWeight.bold),
          headlineMedium: TextStyle(
              color: PrimaryTextColor, fontSize: 24, fontWeight: FontWeight.bold),
          headlineSmall: TextStyle(
              color: PrimaryTextColor, fontSize: 20, fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(color: PrimaryTextColor, fontSize: 16),
          bodyMedium: TextStyle(color: SecondaryTextColor, fontSize: 14),
          labelLarge: TextStyle(
              color: AppBackgroundColor, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: CardBackgroundColor,
          hintStyle: const TextStyle(color: SecondaryTextColor),
          prefixIconColor: SecondaryTextColor,
          suffixIconColor: SecondaryTextColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.0),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.0),
            borderSide: const BorderSide(color: PrimaryGradientEnd, width: 2.0),
          ),
        ),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const SplashScreen(),
    );
  }
}
