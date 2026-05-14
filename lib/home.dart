import 'package:flutter/material.dart';
import 'booking.dart';
import 'emergency.dart';
import 'other.dart';
import 'profile_page.dart';
import 'services_page.dart';
import 'complaints_page.dart';
import 'suggestions_page.dart';
import 'news.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> latestNews = [
    {
      "title": "New Park Inauguration",
      "details": "A new park was inaugurated in the city center today.",
      "image": "assets/park.jpg",
    },
    {
      "title": "City Council Meeting",
      "details": "The monthly city council meeting will be held next week.",
      "image": "assets/c.jpg",
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        // Wrap everything in a scroll view
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 48, 2, 2),
                Color.fromARGB(255, 150, 47, 47),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                const SizedBox(height: 40),
                _buildTopBar(context), // TOP BAR FIRST
                const SizedBox(height: 24),
                _buildCardsGrid(context), // GRID OF SERVICE CARDS AFTER TOP BAR
                const SizedBox(height: 20),
                _buildLatestNewsSection(context), // NEWS SECTION NOW AT BOTTOM
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Top Bar with Profile, Title, and Settings
  Widget _buildTopBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => ProfilePage()));
          },
          child: const CircleAvatar(
            radius: 24,
            backgroundImage: AssetImage('assets/rashid.jpeg'),
          ),
        ),
        const Text(
          "Talk to Commissioner",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        IconButton(
          icon: const Icon(Icons.settings, size: 30, color: Colors.white),
          onPressed: () {},
        ),
      ],
    );
  }

  // Grid of Service Cards
  Widget _buildCardsGrid(BuildContext context) {
    return GridView.count(
      shrinkWrap: true, // Prevent grid from expanding to take all space
      crossAxisCount: 2,
      crossAxisSpacing: 20,
      mainAxisSpacing: 20,
      children: [
        _buildCard(
            context, 'Our Services', 'assets/services.png', ServicesPage()),
        _buildCard(context, 'Bookings', 'assets/bookings.png', BookingPage()),
        _buildCard(context, 'Emergency Contacts', 'assets/emergency.png',
            EmergencyContactsPage()),
        _buildCard(
            context, 'Complaints', 'assets/complaints.png', ComplaintsPage()),
        _buildCard(context, 'Suggestions', 'assets/suggestions.png',
            SuggestionsPage()),
        _buildCard(context, 'Other', 'assets/other.png', OtherPage()),
      ],
    );
  }

  // Card builder for service grid with fixed image size
  Widget _buildCard(
      BuildContext context, String title, String imagePath, Widget page) {
    return GestureDetector(
      onTap: () => Navigator.push(
          context, MaterialPageRoute(builder: (context) => page)),
      child: Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 4,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Wrapping image inside a container with fixed size
            Container(
              height: 60, // Fixed height
              width: 60, // Fixed width
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(imagePath),
                  fit: BoxFit.cover, // Ensure the image covers the container
                ),
                borderRadius: BorderRadius.circular(10), // Rounded corners
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: Colors.black, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  // News Section with fixed image size for news images
  Widget _buildLatestNewsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Latest News",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => NewsFeedScreen()));
              },
              child: const Text(
                "See More",
                style: TextStyle(color: Colors.blue, fontSize: 16),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Column(
          children: latestNews.map((news) {
            return Card(
              color: Colors.white.withOpacity(0.9),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      news["title"]!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      news["details"]!,
                      style: const TextStyle(color: Colors.black87),
                    ),
                    const SizedBox(height: 8),
                    // Wrapping news image with fixed size
                    Container(
                      height: 100, // Fixed height for the image
                      width: double.infinity, // Full width of the container
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(news["image"]!),
                          fit:
                              BoxFit.cover, // Ensure the image covers the space
                        ),
                        borderRadius:
                            BorderRadius.circular(10), // Rounded corners
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
