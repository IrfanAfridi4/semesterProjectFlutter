import 'package:flutter/material.dart';
import 'student_info_screen.dart';

class LoginScreen extends StatelessWidget {
  final String name;
  final String regNo;
  final String semester;
  final String department;
  final String course;
  final String username;
  final String password;

  LoginScreen({
    super.key,
    required this.name,
    required this.regNo,
    required this.semester,
    required this.department,
    required this.course,
    required this.username,
    required this.password,
  });

  final TextEditingController usernameController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login"), backgroundColor: Colors.green),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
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
                if (usernameController.text == username &&
                    passwordController.text == password) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => StudentInfoScreen(
                        name: name,
                        regNo: regNo,
                        semester: semester,
                        department: department,
                        course: course,
                      ),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Invalid Username or Password"),
                    ),
                  );
                }
              },
              child: const Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
