import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFF2F3F7),
        body: const Center(child: PostCard()),
      ),
    );
  }
}

class PostCard extends StatelessWidget {
  const PostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile section
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: Colors.amberAccent,
                radius: 18,
                child: Text("👨‍💻", style: TextStyle(fontSize: 20)),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Krishnakant Gupta",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    "2 hours ago",
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Post text
          const Text(
            "Just finished building my first Flutter app! The widgets system is incredible 🚀",
            style: TextStyle(fontSize: 15, height: 1.4),
          ),
          const SizedBox(height: 16),

          // Image section (gradient box)
          Container(
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: const LinearGradient(
                colors: [Color(0xFFD9E4F5), Color(0xFFFCE1E4)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Center(
              child: Text("📱", style: TextStyle(fontSize: 32)),
            ),
          ),
          const SizedBox(height: 16),

          // Likes and comments
          Row(
            children: const [
              Icon(Icons.favorite, color: Colors.pink, size: 18),
              SizedBox(width: 4),
              Text("69 likes", style: TextStyle(color: Colors.grey)),
              SizedBox(width: 16),
              Icon(Icons.mode_comment_outlined, color: Colors.grey, size: 18),
              SizedBox(width: 4),
              Text("9 comments", style: TextStyle(color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}
