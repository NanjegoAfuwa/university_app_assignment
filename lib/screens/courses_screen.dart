import 'package:flutter/material.dart';
import 'course_detail_screen.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final courses = [
      {"name": "Mobile Development", "code": "CSC101"},
      {"name": "Database Systems", "code": "CSC202"},
      {"name": "Artificial Intelligence", "code": "CSC303"},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: courses.length,
      itemBuilder: (context, i) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(color: Colors.grey.shade200, blurRadius: 6)
            ],
          ),
          child: ListTile(
            leading: const Icon(Icons.book, color: Colors.indigo),
            title: Text(courses[i]["name"]!),
            subtitle: Text(courses[i]["code"]!),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      CourseDetailScreen(course: courses[i]["name"]!),
                ),
              );
            },
          ),
        );
      },
    );
  }
}