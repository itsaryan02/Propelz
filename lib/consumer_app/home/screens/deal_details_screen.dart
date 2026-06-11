// lib/consumer_app/home/screens/deal_details_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:propelz/business_app/providers/deal_provider.dart';

class DealDetailsScreen extends StatelessWidget {
  final String dealId;

  // FIXED: Constructor now accepts the named parameter 'dealId' from HomeScreen
  const DealDetailsScreen({super.key, required this.dealId});

  @override
  Widget build(BuildContext context) {
    final dealProvider = context.watch<DealProvider>();

    // Locate the specific deal item in state memory
    final dealIndex = dealProvider.deals.indexWhere((d) => d.dealId == dealId);

    if (dealIndex == -1) {
      return const Scaffold(
        body: Center(child: Text("Campaign not found or has been removed.")),
      );
    }

    final deal = dealProvider.deals[dealIndex];

    // Dynamically calculate the active expiration delta
    final daysRemaining = deal.endDate.difference(DateTime.now()).inDays;
    final expiryText = daysRemaining > 0
        ? "$daysRemaining Days"
        : "Expiring Soon";

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// IMAGE
            Stack(
              children: [
                Image.network(
                  deal.coverImage,
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 300,
                      color: Colors.grey[300],
                      child: const Icon(
                        Icons.image,
                        size: 50,
                        color: Colors.grey,
                      ),
                    );
                  },
                ),
                Positioned(
                  top: 50,
                  left: 20,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    deal.dealTitle,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    deal.description,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 30),

                  infoTile(Icons.storefront, "Shop Name", deal.businessName),
                  infoTile(
                    Icons.location_on,
                    "Distance",
                    "${deal.distance.toStringAsFixed(1)} KM Away",
                  ),
                  infoTile(Icons.timer_outlined, "Expires In", expiryText),
                  infoTile(
                    Icons.discount_outlined,
                    "Offer Value",
                    "${deal.discountPercentage.toInt()}% OFF",
                  ),
                  infoTile(
                    Icons.restaurant_menu_outlined,
                    "Dietary Type",
                    deal.foodType,
                  ),

                  const SizedBox(height: 30),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            context.read<DealProvider>().toggleLike(deal.dealId);
                          },
                          icon: Icon(
                            deal.isLikedByCustomer
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: deal.isLikedByCustomer ? Colors.red : null,
                          ),
                          label: Text(deal.isLikedByCustomer ? "Saved" : "Save"),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Share sheet (mock)")),
                            );
                          },
                          icon: const Icon(Icons.share_outlined),
                          label: const Text("Share"),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Coupon revealed (mock): PROP-1A2B • ${deal.businessName}",
                            ),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        "Avail / Reveal Coupon",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget infoTile(IconData icon, String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
