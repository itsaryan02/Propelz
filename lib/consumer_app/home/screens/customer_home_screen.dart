import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../business_app/providers/deal_provider.dart';
import '../../../business_app/models/deal_model.dart';
import '../../../onboarding/providers/auth_provider.dart';
import '../../../routes/route_names.dart';

class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final deals = context.watch<DealProvider>();

    final trending = deals.trendingDeals;
    final nearby = deals.nearbyDeals;

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hello",
              style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
            ),
            Text(
              auth.firstName.isEmpty ? "User" : auth.firstName,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.pushNamed(context, RouteNames.notifications),
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            _LocationCard(city: auth.city.isEmpty ? "Mumbai" : auth.city),
            const SizedBox(height: 12),
            _SearchBar(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Search will be added in Phase 2"),
                  ),
                );
              },
            ),
            const SizedBox(height: 18),
            _SectionHeader(
              title: "Trending deals",
              actionText: "See all",
              onAction: () {},
            ),
            const SizedBox(height: 10),
            _DealHorizontalList(
              deals: trending,
              onTapDeal: (d) => _openDeal(context, d),
            ),
            const SizedBox(height: 18),
            _SectionHeader(
              title: "Nearby offers",
              actionText: "See all",
              onAction: () {},
            ),
            const SizedBox(height: 10),
            ...nearby.map(
              (d) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _DealListTile(
                  deal: d,
                  onTap: () => _openDeal(context, d),
                ),
              ),
            ),
            if (nearby.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Text(
                  "No deals found nearby (mock data).",
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ),
            const SizedBox(height: 16),
            _CreateDealCtaCard(
              canAccessMerchantMode: auth.canAccessMerchantMode,
              onTap: () {
                if (auth.canAccessMerchantMode) {
                  auth.setRole(UserRole.merchant);
                  Navigator.pushReplacementNamed(
                    context,
                    RouteNames.merchantShell,
                  );
                } else {
                  Navigator.pushNamed(context, RouteNames.merchantKyc);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  void _openDeal(BuildContext context, DealModel deal) {
    // Update views (mock)
    context.read<DealProvider>().incrementViews(deal.dealId);
    Navigator.pushNamed(context, RouteNames.dealDetail, arguments: deal.dealId);
  }
}

class _LocationCard extends StatelessWidget {
  final String city;
  const _LocationCard({required this.city});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blue.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.location_on_outlined, color: Colors.blue),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Your location",
                  style: TextStyle(color: Colors.grey.shade600),
                ),
                Text(
                  city,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Manual location change in Phase 2"),
                ),
              );
            },
            child: const Text("Change"),
          ),
        ],
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  final VoidCallback onTap;
  const _SearchBar({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.search, color: Colors.grey.shade700),
            const SizedBox(width: 10),
            Text(
              "Search deals, brands, categories…",
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String actionText;
  final VoidCallback onAction;
  const _SectionHeader({
    required this.title,
    required this.actionText,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        TextButton(onPressed: onAction, child: Text(actionText)),
      ],
    );
  }
}

class _DealHorizontalList extends StatelessWidget {
  final List<DealModel> deals;
  final void Function(DealModel) onTapDeal;
  const _DealHorizontalList({required this.deals, required this.onTapDeal});

  @override
  Widget build(BuildContext context) {
    if (deals.isEmpty) {
      return Text(
        "No trending deals (mock).",
        style: TextStyle(color: Colors.grey.shade600),
      );
    }
    return SizedBox(
      height: 170,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: deals.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final d = deals[index];
          return InkWell(
            onTap: () => onTapDeal(d),
            borderRadius: BorderRadius.circular(18),
            child: Container(
              width: 260,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    d.dealTitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    d.businessName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      _Badge(
                        text: "${d.discountPercentage.toStringAsFixed(0)}% OFF",
                      ),
                      const SizedBox(width: 8),
                      _Badge(text: "${d.distance.toStringAsFixed(1)} km"),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _DealListTile extends StatelessWidget {
  final DealModel deal;
  final VoidCallback onTap;
  const _DealListTile({required this.deal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 56,
              height: 56,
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
                  Text(
                    deal.dealTitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    deal.businessName,
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _Badge(
                        text:
                            "${deal.discountPercentage.toStringAsFixed(0)}% OFF",
                      ),
                      _Badge(text: "${deal.distance.toStringAsFixed(1)} km"),
                      _Badge(text: deal.category),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  const _Badge({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xffF1F3F5),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _CreateDealCtaCard extends StatelessWidget {
  final bool canAccessMerchantMode;
  final VoidCallback onTap;
  const _CreateDealCtaCard({
    required this.canAccessMerchantMode,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xff5B2EFF), Color(0xff2D7DFF)],
          ),
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.deepPurple.withValues(alpha: 0.22),
              blurRadius: 18,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            const Icon(Icons.storefront, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    canAccessMerchantMode
                        ? "Switch to Merchant mode"
                        : "Create a Deal",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Grow your business with location-aware deals and analytics.",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward, color: Colors.white),
          ],
        ),
      ),
    );
  }
}
