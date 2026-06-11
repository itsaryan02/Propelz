import 'package:flutter/material.dart';

class CustomerCard extends StatelessWidget {
  final VoidCallback onTap;

  const CustomerCard({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: const Icon(Icons.person),
        title: const Text("Customer"),
        subtitle: const Text("Browse and avail deals"),
      ),
    );
  }
}
