import 'package:flutter/material.dart';
import 'bookingd.dart'; // Import the BookingDetailsPage

class BookingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Book Facilities",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFF300202), // Dark Red
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _buildFacilityCard(
              context,
              "Auditoriums",
              "Book spacious auditoriums for events and conferences.",
              Icons.audiotrack,
            ),
            SizedBox(height: 15),
            _buildFacilityCard(
              context,
              "Sports Halls",
              "Book sports halls for tournaments and training sessions.",
              Icons.sports_soccer,
            ),
            SizedBox(height: 15),
            _buildFacilityCard(
              context,
              "Reception Halls",
              "Book elegant reception halls for weddings and parties.",
              Icons.celebration,
            ),
            SizedBox(height: 15),
            _buildFacilityCard(
              context,
              "Pools",
              "Book swimming pools for recreational or training purposes.",
              Icons.pool,
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to create a facility card
  Widget _buildFacilityCard(
      BuildContext context, String title, String description, IconData icon) {
    return FadeAnimation(
      delay: 200, // Delay for fade animation
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        color: Color(0xFFD19292), // Soft Red Accent
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon,
                      size: 30, color: Color(0xFF300202)), // Dark Red Icon
                  SizedBox(width: 10),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF300202), // Dark Red Text
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 15),
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF962F2F), // Firebrick Red button
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            BookingDetailsPage(facilityName: title),
                      ),
                    );
                  },
                  child: Text(
                    "Book Now",
                    style: TextStyle(
                      color: Colors.white,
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
