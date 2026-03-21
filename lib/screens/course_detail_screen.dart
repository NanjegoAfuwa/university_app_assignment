import 'package:flutter/material.dart';

class CourseDetailScreen extends StatelessWidget {
  final String course;
  const CourseDetailScreen({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(course)),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text("Course details here..."),
      ),
    );
  }
}