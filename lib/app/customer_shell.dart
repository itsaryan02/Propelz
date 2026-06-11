import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../onboarding/providers/auth_provider.dart';
import '../routes/route_names.dart';
import '../consumer_app/home/screens/customer_home_screen.dart';
import '../consumer_app/home/screens/flash_deals_screen.dart';
import '../consumer_app/home/screens/saved_deals_screen.dart';
import '../consumer_app/profile/customer_profile_tab.dart';

class CustomerShell extends StatefulWidget {
  const CustomerShell({super.key});

  @override
  State<CustomerShell> createState() => _CustomerShellState();
}

class _CustomerShellState extends State<CustomerShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    final pages = <Widget>[
      const CustomerHomeScreen(),
      const FlashDealsScreen(),
      const SavedDealsScreen(),
      const CustomerProfileTab(),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.bolt_outlined),
            selectedIcon: Icon(Icons.bolt),
            label: 'Flash',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border),
            selectedIcon: Icon(Icons.bookmark),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Entry point to merchant onboarding (US-05)
          if (auth.canAccessMerchantMode) {
            auth.setRole(UserRole.merchant);
            Navigator.pushReplacementNamed(context, RouteNames.merchantShell);
          } else {
            Navigator.pushNamed(context, RouteNames.merchantKyc);
          }
        },
        icon: const Icon(Icons.storefront),
        label: Text(auth.canAccessMerchantMode ? 'Merchant Mode' : 'Create a Deal'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
    );
  }
}

