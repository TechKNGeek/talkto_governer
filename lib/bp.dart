import 'package:flutter/material.dart';

class BuildingPermitPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Building Permit Services',
          style: TextStyle(color: Colors.black), // Black text for contrast
        ),
        backgroundColor: Colors.white, // White app bar
        iconTheme: const IconThemeData(color: Colors.black), // Black icons
        elevation: 2, // Slight shadow for a professional look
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
        child: Column(
          children: [
            const SizedBox(height: 20), // Add some spacing at the top
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildServiceCard(context, 'Submit Application',
                        Icons.upload_file, '/submitApplication'),
                    _buildServiceCard(context, 'Track Application',
                        Icons.track_changes, '/trackStatus'),
                    _buildServiceCard(
                        context, 'Pay Fees', Icons.payment, '/payFees'),
                    _buildServiceCard(context, 'Guidelines & Compliance',
                        Icons.library_books, '/guidelines'),
                    _buildServiceCard(context, 'Book Appointment',
                        Icons.calendar_today, '/bookAppointment'),
                    _buildServiceCard(context, 'Submit Complaints',
                        Icons.report_problem, '/complaints'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceCard(
      BuildContext context, String title, IconData icon, String route) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: Colors.white, // Solid White Card
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: CircleAvatar(
          backgroundColor: const Color.fromARGB(255, 48, 2, 2), // Dark Red
          child: Icon(icon, color: Colors.white), // White icon
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black, // Black text for readability
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.black54),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}
