import 'package:flutter/material.dart';
import 'login_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final nameController = TextEditingController();
  final regController = TextEditingController();
  final semesterController = TextEditingController();
  final departmentController = TextEditingController();
  final courseController = TextEditingController();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Registration"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Name"),
              ),
              TextField(
                controller: regController,
                decoration: const InputDecoration(labelText: "Registration No"),
              ),
              TextField(
                controller: semesterController,
                decoration: const InputDecoration(labelText: "Semester"),
              ),
              TextField(
                controller: departmentController,
                decoration: const InputDecoration(labelText: "Department"),
              ),
              TextField(
                controller: courseController,
                decoration: const InputDecoration(labelText: "Course"),
              ),
              TextField(
                controller: usernameController,
                decoration: const InputDecoration(labelText: "Username"),
              ),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: "Password"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LoginScreen(
                        name: nameController.text,
                        regNo: regController.text,
                        semester: semesterController.text,
                        department: departmentController.text,
                        course: courseController.text,
                        username: usernameController.text,
                        password: passwordController.text,
                      ),
                    ),
                  );
                },
                child: const Text("Register"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
