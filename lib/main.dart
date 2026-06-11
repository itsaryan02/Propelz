// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'onboarding/providers/auth_provider.dart';
import 'business_app/providers/deal_provider.dart';
import 'routes/app_routes.dart';
import 'routes/route_names.dart';

void main() {
  runApp(const PropelzApp());
}

class PropelzApp extends StatelessWidget {
  const PropelzApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => DealProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Propelz Local Engine',

        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            primary: Colors.deepPurple,
            secondary: Colors.blue,
          ),
          scaffoldBackgroundColor: const Color(0xffF8F9FA),
        ),
        initialRoute: RouteNames.splash,
        onGenerateRoute: AppRoutes.onGenerateRoute,
      ),
    );
  }
}
