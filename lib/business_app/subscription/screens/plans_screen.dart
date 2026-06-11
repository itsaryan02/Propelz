import 'package:flutter/material.dart';

import '../../../routes/route_names.dart';

class PlansScreen extends StatelessWidget {
  const PlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final plans = <_Plan>[
      _Plan(
        id: "free",
        name: "Free",
        price: "₹0 / month",
        highlight: false,
        bullets: const ["1 deal / month", "No video", "Basic analytics"],
      ),
      _Plan(
        id: "basic",
        name: "Basic",
        price: "₹499 / month",
        highlight: true,
        bullets: const ["10 deals / month", "Priority listing", "Analytics + exports"],
      ),
      _Plan(
        id: "advanced",
        name: "Advanced",
        price: "₹1499 / month",
        highlight: false,
        bullets: const ["Unlimited deals", "Promoted placement", "Advanced insights"],
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        title: const Text("Choose a plan"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            "Unlock merchant tools",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            "Select a plan to publish deals and access analytics (US-10).",
            style: TextStyle(color: Colors.grey.shade700),
          ),
          const SizedBox(height: 16),
          ...plans.map((p) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _PlanCard(
                  plan: p,
                  onSelect: () {
                    Navigator.pushNamed(context, RouteNames.merchantPayment, arguments: p.id);
                  },
                ),
              )),
          const SizedBox(height: 10),
          Text(
            "Note: Payment is mocked in this build. Replace with Razorpay + Apple IAP compliant flows later (Roadmap Phase 1).",
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _Plan {
  final String id;
  final String name;
  final String price;
  final bool highlight;
  final List<String> bullets;
  const _Plan({
    required this.id,
    required this.name,
    required this.price,
    required this.highlight,
    required this.bullets,
  });
}

class _PlanCard extends StatelessWidget {
  final _Plan plan;
  final VoidCallback onSelect;
  const _PlanCard({required this.plan, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: plan.highlight ? Border.all(color: Colors.deepPurple, width: 2) : null,
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 14, offset: const Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  plan.name,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              if (plan.highlight)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    "Recommended",
                    style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(plan.price, style: TextStyle(color: Colors.grey.shade800, fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          ...plan.bullets.map((b) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.green, size: 18),
                    const SizedBox(width: 8),
                    Expanded(child: Text(b)),
                  ],
                ),
              )),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton(
              onPressed: onSelect,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text("Select plan"),
            ),
          ),
        ],
      ),
    );
  }
}
