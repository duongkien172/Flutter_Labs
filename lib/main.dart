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
        backgroundColor: Colors.teal,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.white,
                  backgroundImage: AssetImage('images/avatar.png'),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Nguyen Van A',
                  style: TextStyle(
                    fontFamily: 'Pacifico',
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'FLUTTER DEVELOPER',
                  style: TextStyle(
                    fontFamily: 'SourceSans',
                    fontSize: 18,
                    letterSpacing: 3,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal.shade100,
                  ),
                ),
                const SizedBox(
                  height: 24,
                  width: 150,
                  child: Divider(color: Colors.white54),
                ),
                const InfoCard(
                  icon: Icons.phone,
                  text: '+84 123 456 789',
                ),
                const InfoCard(
                  icon: Icons.email,
                  text: 'nguyenvana@email.com',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Widget tự tạo, dùng lại cho cả số điện thoại và email
class InfoCard extends StatelessWidget {
  final IconData icon;
  final String text;

  const InfoCard({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 25),
      child: ListTile(
        leading: Icon(icon, color: Colors.teal),
        title: Text(
          text,
          style: const TextStyle(
            fontFamily: 'SourceSans',
            fontSize: 18,
            color: Colors.teal,
          ),
        ),
      ),
    );
  }
}