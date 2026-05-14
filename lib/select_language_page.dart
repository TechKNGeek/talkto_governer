import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'login.dart';

class SelectLanguagePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 48, 2, 2),
              Color.fromARGB(255, 150, 47, 47),
              Color.fromARGB(255, 209, 146, 146),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 30.0),
                  child: Image.asset(
                    'assets/logo.png',
                    height: MediaQuery.of(context).size.height *
                        0.15, // Scales image
                    width: MediaQuery.of(context).size.width * 0.3,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 20),
                _buildLanguageCard(
                  context,
                  title: "WELCOME",
                  description:
                      "Welcome to The Official Mobile app of Kandy Municipal Council.",
                  buttonText: "English",
                  locale: const Locale('en'),
                ),
                const SizedBox(height: 20),
                _buildLanguageCard(
                  context,
                  title: "සාදරයෙන් පිළිගනිමු",
                  description:
                      "මහනුවර මහ නගර සභාවේ නිල ජංගම යෙදුමට සාදරයෙන් පිළිගනිමු",
                  buttonText: "සිංහල",
                  locale: const Locale('si'),
                ),
                const SizedBox(height: 20),
                _buildLanguageCard(
                  context,
                  title: "வணக்கம்",
                  description:
                      "கண்டி மாநகர சபையின் அதிகாரப்பூர்வ மொபைல் செயலிக்கு வருக",
                  buttonText: "தமிழ்",
                  locale: const Locale('ta'),
                ),
                const SizedBox(height: 30), // Extra space at the bottom
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageCard(
    BuildContext context, {
    required String title,
    required String description,
    required String buttonText,
    required Locale locale,
  }) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: screenWidth * 0.9,
      padding: EdgeInsets.symmetric(
        vertical: screenHeight * 0.02, // Adjust height dynamically
        horizontal: screenWidth * 0.05, // Adjust width dynamically
      ),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.6),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: screenWidth * 0.06, // Dynamic font size
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize:
                  screenWidth * 0.04, // Adjust font size for different screens
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 10),
          _buildLanguageButton(context, buttonText, locale),
        ],
      ),
    );
  }

  Widget _buildLanguageButton(
    BuildContext context,
    String text,
    Locale locale,
  ) {
    return ElevatedButton(
      onPressed: () {
        Get.updateLocale(locale);
        Get.to(() => LoginScreen());
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFB22222),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 0.15,
          vertical: MediaQuery.of(context).size.height * 0.015,
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize:
              MediaQuery.of(context).size.width * 0.045, // Scales button text
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
