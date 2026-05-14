import 'package:flutter/material.dart';
import 'select_language_page.dart';

class StartPage extends StatefulWidget {
  @override
  _StartPageState createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SelectLanguagePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Spacer to move the top image slightly downward
            SizedBox(height: screenHeight * 0.05),

            // Top Image (Centered with a Margin)
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.05), // Small margin on sides
                child: Center(
                  child: Image.asset(
                    "assets/bg_h.png",
                    width:
                        screenWidth * 0.9, // Slightly smaller than full width
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

            // Bottom Image (Full Width)
            SizedBox(
              height: screenHeight * 0.3, // 30% of screen height
              width: screenWidth, // Full width
              child: Image.asset(
                "assets/bg_f.png",
                fit: BoxFit.cover, // Covers full width
              ),
            ),
          ],
        ),
      ),
    );
  }
}
