import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Your App Title',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        title: const Text('Student ID Card'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: Center(
        child: SizedBox(
          height: 200,
          width: 300,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              // crossAxisAlignment: CrossAxisAlignment.,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Column(
                    //   children: [
                    SizedBox(
                      height: 120,
                      width: 100,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          "assets/myPhoto.jpeg",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    //   ],
                    // ),
                  ],
                ),
                Row(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "🧑‍🎓 Tech University",
                          style: TextStyle(color: Colors.white),
                        ),
                        Text(
                          "Krishnakant Gupta",
                          style: TextStyle(color: Colors.white),
                        ),
                        Text(
                          "ID: 2024CS001",
                          style: TextStyle(color: Colors.white),
                        ),
                        Text(
                          "Computer Science",
                          style: TextStyle(color: Colors.white),
                        ),
                        Text(
                          "Batch:- 2024-2026",
                          style: TextStyle(color: Colors.white),
                        ),
                        TextButton(
                          child: Text(
                            "valid until 2026",
                            style: TextStyle(color: Colors.white),
                          ),
                          onPressed: () => print("dont click id button"),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
