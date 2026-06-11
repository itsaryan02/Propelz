import 'package:flutter/material.dart';

class ConsumerNotificationsScreen extends StatelessWidget {
  const ConsumerNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
        ),

        title: const Text(
          "Notifications",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),

        centerTitle: true,
      ),

      body: SafeArea(
        child: Column(
          children: [
            /// TOP ACTIONS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),

                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(16),
                      ),

                      child: const Center(
                        child: Text(
                          "All Notifications",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Container(
                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),

                    child: const Icon(Icons.done_all, color: Colors.green),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            /// NOTIFICATION LIST
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),

                children: [
                  notificationCard(
                    title: "🔥 New Offer Nearby",
                    subtitle:
                        "Flat 50% OFF at Domino's Pizza near your location.",
                    time: "2 min ago",
                    icon: Icons.local_offer,
                    color: Colors.orange,
                    unread: true,
                  ),

                  notificationCard(
                    title: "🎉 Cashback Reward",
                    subtitle:
                        "You received ₹250 cashback on your last purchase.",
                    time: "10 min ago",
                    icon: Icons.account_balance_wallet,
                    color: Colors.green,
                    unread: true,
                  ),

                  notificationCard(
                    title: "📍 Deal Expiring Soon",
                    subtitle: "Your saved Starbucks deal expires in 3 hours.",
                    time: "30 min ago",
                    icon: Icons.timer_outlined,
                    color: Colors.red,
                    unread: false,
                  ),

                  notificationCard(
                    title: "🚗 Nearby Auto Deal",
                    subtitle:
                        "BMW showroom launched a new premium discount offer.",
                    time: "1 hour ago",
                    icon: Icons.directions_car,
                    color: Colors.blue,
                    unread: false,
                  ),

                  notificationCard(
                    title: "🛍 Fashion Sale Alert",
                    subtitle:
                        "Zara and H&M are offering exclusive weekend deals.",
                    time: "Yesterday",
                    icon: Icons.shopping_bag_outlined,
                    color: Colors.purple,
                    unread: false,
                  ),

                  notificationCard(
                    title: "✅ Offer Claimed Successfully",
                    subtitle:
                        "Your Pizza Hut coupon has been claimed successfully.",
                    time: "Yesterday",
                    icon: Icons.check_circle_outline,
                    color: Colors.green,
                    unread: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget notificationCard({
    required String title,
    required String subtitle,
    required String time,
    required IconData icon,
    required Color color,
    required bool unread,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// ICON
          Container(
            width: 55,
            height: 55,

            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
            ),

            child: Icon(icon, color: color, size: 28),
          ),

          const SizedBox(width: 16),

          /// TEXT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    if (unread)
                      Container(
                        width: 10,
                        height: 10,

                        decoration: const BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 8),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.grey,
                    height: 1.4,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    const Icon(Icons.access_time, size: 16, color: Colors.grey),

                    const SizedBox(width: 6),

                    Text(
                      time,
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
