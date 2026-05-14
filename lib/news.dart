import 'package:flutter/material.dart';

class NewsFeedScreen extends StatefulWidget {
  @override
  _NewsFeedScreenState createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Map<String, dynamic>> newsList = [
    {
      "title": "New Park Inauguration",
      "description": "A new park was inaugurated in the city center today.",
      "image": "assets/park.jpg",
      "likes": 120,
      "comments": [],
    },
    {
      "title": "City Council Meeting",
      "description": "The monthly city council meeting will be held next week.",
      "image": "assets/c.jpg",
      "likes": 85,
      "comments": [],
    },
    {
      "title": "Road Construction Update",
      "description":
          "The main road construction is expected to complete by next month.",
      "image": "assets/road.jpg",
      "likes": 200,
      "comments": [],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon:
              Icon(Icons.arrow_back, color: const Color.fromARGB(255, 7, 7, 7)),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          "News Feed",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: const Color.fromARGB(255, 0, 0, 0),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 48, 2, 2),
              Color.fromARGB(255, 150, 47, 47),
              Color.fromARGB(255, 209, 146, 146),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: newsList.length,
          itemBuilder: (context, index) {
            final news = newsList[index];
            return Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.asset(
                      news["image"],
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          news["title"],
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 48, 2, 2),
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          news["description"],
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.thumb_up,
                              color: Color.fromARGB(255, 48, 2, 2)),
                          onPressed: () {
                            setState(() {
                              news["likes"]++;
                            });
                          },
                        ),
                        Text("${news["likes"]} Likes"),
                        Spacer(),
                        IconButton(
                          icon: Icon(Icons.comment,
                              color: Color.fromARGB(255, 48, 2, 2)),
                          onPressed: () {
                            _showCommentDialog(context, index);
                          },
                        ),
                        Text("${news["comments"].length} Comments"),
                        Spacer(),
                        IconButton(
                          icon: Icon(Icons.share,
                              color: Color.fromARGB(255, 48, 2, 2)),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Shared: ${news["title"]}"),
                                backgroundColor: Color.fromARGB(255, 48, 2, 2),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  if (news["comments"].isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16.0, vertical: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Divider(),
                          Text(
                            "Comments:",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color.fromARGB(255, 48, 2, 2),
                            ),
                          ),
                          ...news["comments"].map((comment) {
                            return ListTile(
                              leading: Icon(Icons.person,
                                  color: Color.fromARGB(255, 48, 2, 2)),
                              title: Text(comment),
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _showCommentDialog(BuildContext context, int newsIndex) {
    TextEditingController commentController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add a Comment"),
          content: TextField(
            controller: commentController,
            decoration: InputDecoration(hintText: "Write your comment..."),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel", style: TextStyle(color: Colors.red)),
            ),
            TextButton(
              onPressed: () {
                if (commentController.text.isNotEmpty) {
                  setState(() {
                    newsList[newsIndex]["comments"].add(commentController.text);
                  });
                  Navigator.pop(context);
                }
              },
              child: Text("Post",
                  style: TextStyle(color: Color.fromARGB(255, 48, 2, 2))),
            ),
          ],
        );
      },
    );
  }
}
