import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("About"), backgroundColor: Colors.green),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text(
            "Semester Project\n\n"
            "Mobile App Development\n\n"
            "Developed by Irfan Afridi\n"
            "Department: Computer Science",
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
