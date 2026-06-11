import 'package:flutter/material.dart';

class BusinessCard extends StatelessWidget {
  final VoidCallback onTap;

  const BusinessCard({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: const Icon(Icons.store),
        title: const Text("Business"),
        subtitle: const Text("Create and manage deals"),
      ),
    );
  }
}
