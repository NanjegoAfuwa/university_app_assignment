import 'package:flutter/material.dart';

class DashboardTab extends StatelessWidget {
  const DashboardTab({super.key});

  Widget buildCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: color.withOpacity(0.15),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text(
                title,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Dashboard",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          const Text(
            "Overview of your academic progress",
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 20),

          buildCard(
            title: "Courses",
            value: "6",
            icon: Icons.menu_book,
            color: Colors.deepPurple,
          ),

          const SizedBox(height: 12),

          buildCard(
            title: "GPA",
            value: "4.2",
            icon: Icons.bar_chart,
            color: Colors.orange,
          ),

          const SizedBox(height: 12),

          buildCard(
            title: "Attendance",
            value: "85%",
            icon: Icons.check_circle,
            color: Colors.green,
          ),

          const SizedBox(height: 12),

          buildCard(
            title: "Messages",
            value: "3",
            icon: Icons.message,
            color: Colors.blue,
          ),

          const SizedBox(height: 25),

          const Text(
            "Today's Classes",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          Card(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15)),
            child: const ListTile(
              leading: Icon(Icons.school, color: Colors.deepPurple),
              title: Text("Mobile Development"),
              subtitle: Text("10:00 AM - Room A2"),
            ),
          ),

          Card(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15)),
            child: const ListTile(
              leading: Icon(Icons.computer, color: Colors.orange),
              title: Text("Database Systems"),
              subtitle: Text("2:00 PM - Lab 1"),
            ),
          ),
        ],
      ),
    );
  }
}