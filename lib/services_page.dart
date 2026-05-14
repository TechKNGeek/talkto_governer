import 'package:flutter/material.dart';

import 'bp.dart';
import 'garbage_collecting.dart';

class ServicesPage extends StatelessWidget {
  final List<Map<String, dynamic>> services = [
    {
      "title": "Building Permit / Planning Clearance",
      "icon": Icons.apartment,
      "color": Colors.purple,
      "page": BuildingPermitPage(),
    },
    {
      "title": "Garbage Collection",
      "icon": Icons.delete,
      "color": Colors.brown,
      "page": GarbageCollectionPage(),
    },
    {
      "title": "Child and Elder Care",
      "icon": Icons.family_restroom,
      "color": Colors.pink
    },
    {
      "title": "Disaster Management",
      "icon": Icons.warning,
      "color": Colors.deepOrange
    },
    {
      "title": "Engineering Services",
      "icon": Icons.construction,
      "color": Colors.blueGrey
    },
    {
      "title": "Fire Services",
      "icon": Icons.local_fire_department,
      "color": Colors.redAccent
    },
    {
      "title": "Legal Services",
      "icon": Icons.gavel,
      "color": Colors.blueAccent
    },
    {
      "title": "Outdoor Advertising",
      "icon": Icons.public,
      "color": Colors.cyan
    },
    {"title": "Payments", "icon": Icons.payment, "color": Colors.greenAccent},
    {
      "title": "Public Health",
      "icon": Icons.local_hospital,
      "color": Colors.red
    },
    {
      "title": "Public Libraries",
      "icon": Icons.menu_book,
      "color": Colors.indigo
    },
    {
      "title": "Pre School",
      "icon": Icons.child_care,
      "color": Colors.pinkAccent
    },
    {"title": "Parks", "icon": Icons.park, "color": Colors.green},
    {
      "title": "Play Grounds",
      "icon": Icons.sports_soccer,
      "color": Colors.orangeAccent
    },
    {
      "title": "Permit Licence",
      "icon": Icons.article,
      "color": Colors.blueGrey
    },
    {
      "title": "Social Services",
      "icon": Icons.people,
      "color": Colors.lightBlue
    },
    {
      "title": "Sports and Recreation",
      "icon": Icons.sports,
      "color": Colors.deepOrange
    },
    {"title": "Training Services", "icon": Icons.school, "color": Colors.green},
    {
      "title": "Tenders",
      "icon": Icons.request_quote,
      "color": Colors.deepPurple
    },
    {"title": "Taxes", "icon": Icons.account_balance, "color": Colors.blue},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Services")),
      body: Container(
        decoration: BoxDecoration(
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
        child: Padding(
          padding: EdgeInsets.all(15),
          child: ListView.builder(
            itemCount: services.length,
            itemBuilder: (context, index) {
              final service = services[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => service["page"],
                    ),
                  );
                },
                child: Card(
                  elevation: 5,
                  margin: EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  child: ListTile(
                    contentPadding: EdgeInsets.all(15),
                    leading: CircleAvatar(
                      backgroundColor: service["color"].withOpacity(0.2),
                      child: Icon(service["icon"], color: service["color"]),
                    ),
                    title: Text(
                      service["title"],
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
