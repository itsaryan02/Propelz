import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../onboarding/providers/auth_provider.dart';
import '../routes/route_names.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Route decision after first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) => _routeNext());
  }

  void _routeNext() {
    final auth = context.read<AuthProvider>();

    String next = RouteNames.login;
    if (auth.isLoggedIn) {
      if (!auth.hasCompletedPreferences) {
        next = RouteNames.preferences;
      } else if (auth.role == UserRole.merchant && auth.canAccessMerchantMode) {
        next = RouteNames.merchantShell;
      } else {
        next = RouteNames.customerShell;
      }
    }

    Navigator.of(context).pushReplacementNamed(next);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F9FA),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.deepPurple.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.local_offer_rounded,
                size: 56,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Propelz',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Loading…',
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}

