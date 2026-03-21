import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.indigo,
            child: Icon(Icons.person, size: 50, color: Colors.white),
          ),
          const SizedBox(height: 10),
          const Text("Nanjego Afuwa",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const Text("Computer Science"),

          const SizedBox(height: 20),

          Card(
            child: ListTile(
              leading: const Icon(Icons.email),
              title: const Text("nanjegoafuwa@email.com"),
            ),
          ),

          Card(
            child: ListTile(
              leading: const Icon(Icons.phone),
              title: const Text("+256 703273018"),
            ),
          ),
        ],
      ),
    );
  }
}