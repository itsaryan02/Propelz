// lib/business_app/dashboard/screens/business_dashboard_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:propelz/business_app/providers/deal_provider.dart';
import 'package:propelz/business_app/dashboard/widgets/analytics_screen.dart';

import '../widgets/metric_card.dart';
import '../widgets/deal_card.dart';
import '../../deals/screens/create_deal_screen.dart';

class BusinessDashboardScreen extends StatelessWidget {
  const BusinessDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dealProvider = context.watch<DealProvider>();
    final merchantDeals = dealProvider.deals;

    final int totalActive = merchantDeals.length;
    final int trendingCount = merchantDeals.where((d) => d.isTrending).length;
    final int totalViews = merchantDeals.fold(
      0,
      (sum, item) => sum + item.totalViews,
    );
    final int totalLikes = merchantDeals.fold(
      0,
      (sum, item) => sum + item.totalLikes,
    );

    return Scaffold(
      backgroundColor: const Color(0xffF8F9FA),
      appBar: AppBar(
        title: const Text(
          "Merchant Hub",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.analytics_outlined,
              color: Colors.deepPurple,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AnalyticsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Welcome Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Store Manager Control",
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Propelz Analytics Dashboard",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CreateDealScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text("Create Deal"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            /// Analytics Metrics Row
            Row(
              children: [
                Expanded(
                  child: MetricCard(
                    title: "Active Deals",
                    value: totalActive.toString(),
                    icon: Icons.campaign_outlined,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: MetricCard(
                    title: "Trending Items",
                    value: trendingCount.toString(),
                    icon: Icons.electric_bolt_outlined,
                    color: Colors.amber,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: MetricCard(
                    title: "Total Impressions",
                    value: totalViews.toString(),
                    icon: Icons.visibility_outlined,
                    color: Colors.purple,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: MetricCard(
                    title: "Total Favorites",
                    value: totalLikes.toString(),
                    icon: Icons.favorite_border_outlined,
                    color: Colors.pink,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            /// Recent Content Section Title
            const Text(
              "Your Live Campaign Catalog",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),

            if (merchantDeals.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(40),
                decoration: ContainerDecoration.cardDecoration,
                child: const Column(
                  children: [
                    Icon(
                      Icons.storefront_outlined,
                      size: 60,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 12),
                    Text(
                      "No Deals Available",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Launch a deal using the configuration toolkit above.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: merchantDeals.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final deal = merchantDeals[index];
                  return BusinessDealCard(deal: deal);
                },
              ),
          ],
        ),
      ),
    );
  }
}

class ContainerDecoration {
  static BoxDecoration get cardDecoration => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.03),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  );
}
