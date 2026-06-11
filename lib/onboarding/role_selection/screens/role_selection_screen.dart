import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../widgets/customer_card.dart';
import '../widgets/business_card.dart';

// ✅ temporary screens (replace later with real dashboards)
class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text("Customer Home")));
  }
}

class BusinessDashboardScreen extends StatelessWidget {
  const BusinessDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text("Business Dashboard")));
  }
}

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Select Role")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text(
              "Continue as",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            /// ✅ CUSTOMER OPTION
            CustomerCard(
              onTap: () {
                provider.setRole(UserRole.customer);

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const CustomerHomeScreen()),
                );
              },
            ),

            const SizedBox(height: 20),

            /// ✅ BUSINESS OPTION
            BusinessCard(
              onTap: () {
                provider.setRole(UserRole.merchant);

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const BusinessDashboardScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
