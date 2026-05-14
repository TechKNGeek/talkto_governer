import 'package:flutter/material.dart';

class EmergencyContactsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Emergency Contacts",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black, // Black text for contrast
          ),
        ),
        backgroundColor: Colors.white, // White app bar
        centerTitle: true,
        elevation: 2, // Slight shadow
        iconTheme: const IconThemeData(color: Colors.black), // Black icons
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 48, 2, 2), // Dark Red
              Color.fromARGB(255, 150, 47, 47), // Firebrick Red
              Color.fromARGB(255, 209, 146, 146), // Soft Red Accent
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildButton(context, Icons.phone, "Emergency Numbers"),
                const SizedBox(height: 15),
                _buildButton(
                    context, Icons.local_hospital, "Fire & Rescue / Ambulance"),
                const SizedBox(height: 15),
                _buildButton(context, Icons.info, "Information Center"),
                const SizedBox(height: 15),
                _buildButton(context, Icons.assignment, "Tender Notices"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButton(BuildContext context, IconData icon, String label) {
    return FadeAnimation(
      delay: 200,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white, // White button
          side: const BorderSide(
              color: Color(0xFF300202), width: 2), // Dark Red Border
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 3,
          shadowColor: const Color(0xFF962F2F), // Soft Red Shadow
          minimumSize: const Size(double.infinity, 80),
        ),
        onPressed: () {
          // Add functionality here
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon,
                color: const Color(0xFF300202), size: 30), // Dark Red icon
            const SizedBox(width: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF300202), // Dark Red text
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// FadeAnimation Widget for smooth transitions
class FadeAnimation extends StatelessWidget {
  final Widget child;
  final int delay;

  FadeAnimation({required this.child, this.delay = 0});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 500 + delay),
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)), // Slight upward animation
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
