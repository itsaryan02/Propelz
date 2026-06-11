import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../business_app/providers/deal_provider.dart';
import '../../../routes/route_names.dart';

class FlashDealsScreen extends StatelessWidget {
  const FlashDealsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final deals = context.watch<DealProvider>().deals;
    final flash = deals.where((d) => d.distance <= 1.0).toList();

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        title: const Text("Flash Deals"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              children: [
                Icon(Icons.bolt, color: Colors.orange),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Deals within 1 km. Auto-refresh will be wired when APIs are connected.",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (flash.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 24),
              child: Text(
                "No flash deals right now (mock data).",
                style: TextStyle(color: Colors.grey.shade700),
              ),
            ),
          ...flash.map(
            (d) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                tileColor: Colors.white,
                leading: const CircleAvatar(
                  backgroundColor: Color(0xfffff3e0),
                  child: Icon(Icons.local_offer, color: Colors.orange),
                ),
                title: Text(d.dealTitle, maxLines: 1, overflow: TextOverflow.ellipsis),
                subtitle: Text("${d.businessName} • ${d.distance.toStringAsFixed(1)} km"),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  context.read<DealProvider>().incrementViews(d.dealId);
                  Navigator.pushNamed(context, RouteNames.dealDetail, arguments: d.dealId);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
