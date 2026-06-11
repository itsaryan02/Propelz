// lib/screens/main_navigation_hub.dart

import 'package:flutter/material.dart';
import 'package:propelz/consumer_app/home/screens/home_screen.dart';
import 'package:propelz/business_app/dashboard/screens/business_dashboard_screen.dart';

class MainNavigationHub extends StatefulWidget {
  const MainNavigationHub({super.key});

  @override
  State<MainNavigationHub> createState() => _MainNavigationHubState();
}

class _MainNavigationHubState extends State<MainNavigationHub> {
  int _selectedRoleIndex = 0;

  final List<Widget> _appSpaces = [
    const HomeScreen(),
    const BusinessDashboardScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _appSpaces[_selectedRoleIndex],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: _selectedRoleIndex,
          onDestinationSelected: (index) {
            setState(() {
              _selectedRoleIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore, color: Colors.blue),
              label: 'Customer Mode',
            ),
            NavigationDestination(
              icon: Icon(Icons.storefront_outlined),
              selectedIcon: Icon(Icons.storefront, color: Colors.deepPurple),
              label: 'Merchant Mode',
            ),
          ],
        ),
      ),
    );
  }
}
