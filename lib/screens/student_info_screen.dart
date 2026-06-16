import 'package:flutter/material.dart';
import 'about_screen.dart';

class StudentInfoScreen extends StatelessWidget {
  final String name;
  final String regNo;
  final String semester;
  final String department;
  final String course;

  const StudentInfoScreen({
    super.key,
    required this.name,
    required this.regNo,
    required this.semester,
    required this.department,
    required this.course,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Information"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Name: $name"),
            Text("Registration No: $regNo"),
            Text("Semester: $semester"),
            Text("Department: $department"),
            Text("Course: $course"),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutScreen()),
                );
              },
              child: const Text("About"),
            ),
          ],
        ),
      ),
    );
  }
}
