import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../business_app/providers/deal_provider.dart';
import '../../../routes/route_names.dart';

class SavedDealsScreen extends StatelessWidget {
  const SavedDealsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final all = context.watch<DealProvider>().deals;
    final saved = all.where((d) => d.isLikedByCustomer).toList();

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        title: const Text("Saved"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (saved.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 60),
              child: Column(
                children: [
                  Icon(Icons.bookmark_border, size: 72, color: Colors.grey.shade400),
                  const SizedBox(height: 12),
                  Text(
                    "No saved deals yet",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey.shade800),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Tap the heart on any deal to save it for later.",
                    style: TextStyle(color: Colors.grey.shade600),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ...saved.map(
            (d) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                tileColor: Colors.white,
                leading: const CircleAvatar(
                  backgroundColor: Color(0xffF3E5F5),
                  child: Icon(Icons.favorite, color: Colors.deepPurple),
                ),
                title: Text(d.dealTitle, maxLines: 1, overflow: TextOverflow.ellipsis),
                subtitle: Text("${d.businessName} • ${d.distance.toStringAsFixed(1)} km"),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.pushNamed(context, RouteNames.dealDetail, arguments: d.dealId),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
