import 'package:flutter/material.dart';
import 'package:tripmate_app/config/constants.dart';

class ProfileScreen extends StatelessWidget {
  final String userName;
  final String userEmail;

  const ProfileScreen({
    super.key,
    required this.userName,
    required this.userEmail,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Colors.white, // 👈 Text color inside header
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: PrimaryGradientStart, // 👈 Header color
        elevation: 4, // 👈 Small shadow for visual depth
        automaticallyImplyLeading: false, // 👈 removes the back arrow
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: PrimaryGradientStart,
                child: Text(
                  userName.isNotEmpty ? userName[0].toUpperCase() : '?',
                  style: const TextStyle(fontSize: 40, color: Colors.white),
                ),
              ),
              const SizedBox(height: 10),

              // User Name
              Text(
                userName,
                style: const TextStyle(
                  color: PrimaryTextColor,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // User Email
              Text(
                userEmail,
                style: const TextStyle(
                  color: SecondaryTextColor,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
