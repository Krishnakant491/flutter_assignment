import 'package:flutter/material.dart';

void main() {
  runApp(const ContactProfileApp());
}

class ContactProfileApp extends StatelessWidget {
  const ContactProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ContactProfileScreen(),
    );
  }
}

class ContactProfileScreen extends StatelessWidget {
  const ContactProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F5FF),
      body: Center(
        child: Container(
          width: 300,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade300),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Avatar
              const CircleAvatar(
                radius: 40,
                backgroundColor: Color(0xFFFFEBEE),
                child: Text("👨‍💼", style: TextStyle(fontSize: 40)),
              ),
              const SizedBox(height: 16),

              // Name
              const Text(
                "Krishnakant Gupta",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              const SizedBox(height: 20),

              // Contact Info
              const ContactInfoRow(
                icon: Icons.phone,
                color: Colors.pink,
                text: "+91 1234567890",
              ),
              const SizedBox(height: 10),
              const ContactInfoRow(
                icon: Icons.email,
                color: Colors.blue,
                text: "krishnakant.97200100@email.com",
              ),
              const SizedBox(height: 10),
              const ContactInfoRow(
                icon: Icons.location_on,
                color: Colors.red,
                text: "sinhagad heights, Karvenagar, Pune",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ContactInfoRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;

  const ContactInfoRow({
    super.key,
    required this.icon,
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ),
      ],
    );
  }
}
