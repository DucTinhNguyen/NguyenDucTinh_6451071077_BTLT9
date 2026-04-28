import 'package:flutter/material.dart';
import '../controllers/auth_controller.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final auth = AuthController();

  String error = "";

  void register() async {
    String? result = await auth.register(
      emailController.text.trim(),
      passController.text.trim(),
    );

    if (result == null) {
      Navigator.pop(context);
    } else {
      setState(() => error = result ?? "Lỗi");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Đăng ký")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("6451071077"),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),

            TextField(
              controller: passController,
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
            ),

            const SizedBox(height: 10),

            Text(error, style: const TextStyle(color: Colors.red)),

            ElevatedButton(
              onPressed: register,
              child: const Text("Đăng ký"),
            ),
          ],
        ),
      ),
    );
  }
}