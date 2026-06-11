import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../onboarding/providers/auth_provider.dart';
import '../../../routes/route_names.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final planId = (ModalRoute.of(context)?.settings.arguments as String?) ?? "basic";
    final title = switch (planId) {
      "free" => "Free plan activation",
      "advanced" => "Advanced plan payment",
      _ => "Basic plan payment",
    };

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Payment summary", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Expanded(child: Text("Plan")),
                      Text(planId.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Expanded(child: Text("Amount")),
                      Text(
                        planId == "free" ? "₹0" : (planId == "advanced" ? "₹1499" : "₹499"),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Expanded(child: Text("Method")),
                      Text(
                        planId == "free" ? "N/A" : "Mock UPI/Card",
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
              child: Text(
                "This is a frontend-only mocked payment screen. Replace with Razorpay + iOS-compliant purchase flows in Phase 1 roadmap.",
                style: TextStyle(color: Colors.grey.shade700),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: () {
                  final auth = context.read<AuthProvider>();
                  auth.setMerchantPlanActive(true);
                  auth.setRole(UserRole.merchant);
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    RouteNames.merchantShell,
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: Text(planId == "free" ? "Activate plan" : "Pay & continue"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
