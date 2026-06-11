import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../onboarding/providers/auth_provider.dart';
import '../../routes/route_names.dart';

class MerchantSettingsScreen extends StatelessWidget {
  const MerchantSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: const Color(0xffF8F9FA),
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Color(0xffF3E5F5),
                  child: Icon(Icons.storefront, color: Colors.deepPurple),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Merchant Account", style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(
                        auth.customerMobile.isEmpty ? "—" : auth.customerMobile,
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.notifications_outlined),
                  title: const Text("Notifications"),
                  subtitle: const Text("Renewals, disputes, alerts (mock)"),
                  onTap: () => Navigator.pushNamed(context, RouteNames.merchantNotifications),
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(Icons.language_outlined),
                  title: Text("Language"),
                  subtitle: Text("Hindi localisation in Phase 1 roadmap"),
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(Icons.security_outlined),
                  title: Text("Privacy & compliance"),
                  subtitle: Text("DPDPA flows in Phase 1 roadmap"),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.explore_outlined),
                  title: const Text("Switch to customer mode"),
                  onTap: () {
                    auth.setRole(UserRole.customer);
                    Navigator.pushNamedAndRemoveUntil(context, RouteNames.customerShell, (route) => false);
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.red),
                  title: const Text("Log out"),
                  onTap: () {
                    final provider = context.read<AuthProvider>();
                    provider.setLoggedIn(false);
                    provider.setRole(UserRole.customer);
                    Navigator.pushNamedAndRemoveUntil(context, RouteNames.login, (route) => false);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 14, offset: const Offset(0, 6))],
      ),
      child: child,
    );
  }
}

