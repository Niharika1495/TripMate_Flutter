import 'package:flutter/material.dart';
import 'package:tripmate_app/config/constants.dart';
import 'package:tripmate_app/features/auth/home_screen.dart';

class HelpScreen extends StatefulWidget {
  final String userName;
  final String userEmail;

  const HelpScreen({super.key, required this.userName, required this.userEmail});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  final TextEditingController _feedbackController = TextEditingController();

  void _submitFeedback() {
    String feedback = _feedbackController.text.trim();
    if (feedback.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please write your feedback before submitting.'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    // ✅ You can store or send feedback to backend later here

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Thank you for your feedback!'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );

    // ✅ Navigate back to HomeScreen after short delay
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomeScreen(
            userName: widget.userName,
            userEmail: widget.userEmail,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppBackgroundColor,
      appBar: AppBar(
        title: const Text('Help & Support', style: TextStyle(color: PrimaryTextColor)),
        backgroundColor: AppBackgroundColor,
        elevation: 2,
        iconTheme: const IconThemeData(color: PrimaryTextColor),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              const Text(
                'Need Help?',
                style: TextStyle(
                  fontSize: 22,
                  color: PrimaryTextColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),

              const Text(
                '📞 Helpline: +91 98765 43210',
                style: TextStyle(color: SecondaryTextColor, fontSize: 16),
              ),
              const SizedBox(height: 10),

              const Text(
                '✉️ Email: support@tripmateapp.com',
                style: TextStyle(color: SecondaryTextColor, fontSize: 16),
              ),

              const SizedBox(height: 30),

              const Text(
                'Feedback',
                style: TextStyle(
                  color: PrimaryTextColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),

              TextField(
                controller: _feedbackController,
                maxLines: 5,
                style: const TextStyle(color: PrimaryTextColor),
                decoration: InputDecoration(
                  hintText: 'Write your feedback here...',
                  hintStyle: const TextStyle(color: SecondaryTextColor),
                  filled: true,
                  fillColor: CardBackgroundColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: PrimaryGradientStart,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: _submitFeedback,
                  child: const Text(
                    'Submit',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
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
