import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/deal_provider.dart';
import '../../models/deal_model.dart';
import 'create_deal_screen.dart';
import 'edit_deal_screen.dart';

class ActiveDealsScreen extends StatelessWidget {
  const ActiveDealsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final deals = context.watch<DealProvider>().deals;

    return Scaffold(
      backgroundColor: const Color(0xffF8F9FA),
      appBar: AppBar(
        title: const Text("Deals"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateDealScreen()));
            },
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (deals.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 50),
              child: Column(
                children: [
                  Icon(Icons.campaign_outlined, size: 72, color: Colors.grey.shade400),
                  const SizedBox(height: 12),
                  const Text("No deals yet", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text("Create your first campaign to start reaching nearby customers.", style: TextStyle(color: Colors.grey.shade700)),
                ],
              ),
            ),
          ...deals.map((d) => _DealRow(deal: d)),
        ],
      ),
    );
  }
}

class _DealRow extends StatelessWidget {
  final DealModel deal;
  const _DealRow({required this.deal});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 6))],
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.deepPurple.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.local_offer, color: Colors.deepPurple),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(deal.dealTitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text("${deal.category} • ${deal.distance.toStringAsFixed(1)} km", style: TextStyle(color: Colors.grey.shade700)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    _Chip(text: "Views ${deal.totalViews}"),
                    _Chip(text: "Likes ${deal.totalLikes}"),
                  ],
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (v) {
              if (v == "edit") {
                Navigator.push(context, MaterialPageRoute(builder: (_) => EditDealScreen(deal: deal)));
              }
              if (v == "delete") {
                context.read<DealProvider>().deleteDeal(deal.dealId);
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: "edit", child: Text("Edit")),
              PopupMenuItem(value: "delete", child: Text("Delete")),
            ],
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  const _Chip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: const Color(0xffF1F3F5), borderRadius: BorderRadius.circular(999)),
      child: Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
    );
  }
}
