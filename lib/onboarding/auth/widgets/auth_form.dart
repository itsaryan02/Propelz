import 'package:flutter/material.dart';

class AuthForm extends StatelessWidget {
  const AuthForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            decoration: const InputDecoration(labelText: "Mobile Number"),
          ),
          const SizedBox(height: 12),
          TextField(
            decoration: const InputDecoration(labelText: "Password"),
            obscureText: true,
          ),
        ],
      ),
    );
  }
}
