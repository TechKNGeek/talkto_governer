import 'package:flutter/material.dart';

class GarbageCollectionPage extends StatefulWidget {
  @override
  _GarbageCollectionPageState createState() => _GarbageCollectionPageState();
}

class _GarbageCollectionPageState extends State<GarbageCollectionPage> {
  final List<Map<String, String>> areas = [
    {"name": "Kandy City", "schedule": "Monday, Wednesday, Friday"},
    {"name": "Peradeniya", "schedule": "Tuesday, Thursday, Saturday"},
    {"name": "Katugastota", "schedule": "Monday, Thursday"},
    {"name": "Ampitiya", "schedule": "Wednesday, Saturday"},
    {"name": "Tennekumbura", "schedule": "Tuesday, Friday"},
    {"name": "Pilimathalawa", "schedule": "Monday, Thursday"},
  ];

  List<Map<String, String>> filteredAreas = [];

  @override
  void initState() {
    super.initState();
    filteredAreas = areas;
  }

  void filterAreas(String query) {
    setState(() {
      filteredAreas = areas
          .where((area) =>
              area["name"]!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Garbage Collection',
          style: TextStyle(
            color: Color.fromARGB(255, 48, 2, 2), // Dark Red Text
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white, // White App Bar
        elevation: 0, // Remove Shadow
        iconTheme: IconThemeData(
            color: Color.fromARGB(255, 48, 2, 2)), // Dark Red Icons
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 48, 2, 2), // Dark Red
              Color.fromARGB(255, 150, 47, 47), // Medium Red
              Color.fromARGB(255, 209, 146, 146), // Light Red
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(15),
              child: TextField(
                onChanged: filterAreas,
                decoration: InputDecoration(
                  hintText: 'Search your area...',
                  prefixIcon:
                      Icon(Icons.search, color: Color.fromARGB(255, 48, 2, 2)),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 10),
                itemCount: filteredAreas.length,
                itemBuilder: (context, index) {
                  return _buildListTile(
                    filteredAreas[index]["name"]!,
                    filteredAreas[index]["schedule"]!,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListTile(String area, String schedule) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 3,
      margin: EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        contentPadding: EdgeInsets.all(15),
        title: Text(
          area,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 48, 2, 2), // Dark Red
          ),
        ),
        subtitle: Text(
          'Collection: $schedule',
          style: TextStyle(color: Colors.grey[700]),
        ),
        leading: CircleAvatar(
          backgroundColor: Color.fromARGB(255, 150, 47, 47), // Medium Red
          child: Icon(Icons.delete, color: Colors.white),
        ),
      ),
    );
  }
}
