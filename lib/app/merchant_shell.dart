import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../onboarding/providers/auth_provider.dart';
import '../routes/route_names.dart';
import '../business_app/dashboard/screens/business_dashboard_screen.dart';
import '../business_app/deals/screens/active_deals_screen.dart';
import '../business_app/dashboard/widgets/analytics_screen.dart';
import '../business_app/deals/screens/redeem_screen.dart';
import '../business_app/settings/merchant_settings_screen.dart';

class MerchantShell extends StatefulWidget {
  const MerchantShell({super.key});

  @override
  State<MerchantShell> createState() => _MerchantShellState();
}

class _MerchantShellState extends State<MerchantShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    final pages = <Widget>[
      const BusinessDashboardScreen(),
      const ActiveDealsScreen(),
      const RedeemScreen(),
      const AnalyticsScreen(),
      const MerchantSettingsScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.campaign_outlined),
            selectedIcon: Icon(Icons.campaign),
            label: 'Deals',
          ),
          NavigationDestination(
            icon: Icon(Icons.qr_code_scanner_outlined),
            selectedIcon: Icon(Icons.qr_code_scanner),
            label: 'Redeem',
          ),
          NavigationDestination(
            icon: Icon(Icons.query_stats_outlined),
            selectedIcon: Icon(Icons.query_stats),
            label: 'Insights',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Quick switch back to customer mode
          auth.setRole(UserRole.customer);
          Navigator.pushReplacementNamed(context, RouteNames.customerShell);
        },
        icon: const Icon(Icons.explore),
        label: const Text('Customer Mode'),
      ),
    );
  }
}
