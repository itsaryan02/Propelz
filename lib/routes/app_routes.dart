import 'package:flutter/material.dart';

import '../app/splash_screen.dart';
import '../app/customer_shell.dart';
import '../app/merchant_shell.dart';

import '../onboarding/auth/screens/otp_login_screen.dart';
import '../onboarding/auth/screens/otp_screen.dart';
import '../onboarding/auth/screens/signup_screen.dart';

import '../consumer_app/preferences/screens/preferences_screen.dart';
import '../consumer_app/Categories/categories_screen.dart';
import '../consumer_app/notifications/screens/consumer_notifications_screen.dart';
import '../consumer_app/setting/settings_screen.dart';
import '../consumer_app/home/screens/deal_details_screen.dart';

import '../business_app/onboarding/merchant_kyc_screen.dart';
import '../business_app/subscription/screens/plans_screen.dart';
import '../business_app/subscription/screens/payment_screen.dart';
import '../business_app/notifications/screens/business_notifications_screen.dart';
import '../business_app/settings/merchant_settings_screen.dart';

import 'route_names.dart';

class AppRoutes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      // Auth
      case RouteNames.login:
        return MaterialPageRoute(builder: (_) => const OtpLoginScreen());
      case RouteNames.otp:
        final phone = (settings.arguments as String?) ?? '';
        return MaterialPageRoute(builder: (_) => OtpScreen(phone: phone));
      case RouteNames.signup:
        // Extract the verified mobile number passed from the verification flow
        final verifiedMobile = (settings.arguments as String?) ?? '';
        return MaterialPageRoute(
          builder: (_) => ConsumerSignupScreen(verifiedMobile: verifiedMobile),
        );
      case RouteNames.preferences:
        return MaterialPageRoute(builder: (_) => const PreferencesScreen());

      // Shells
      case RouteNames.customerShell:
        return MaterialPageRoute(builder: (_) => const CustomerShell());
      case RouteNames.merchantShell:
        return MaterialPageRoute(builder: (_) => const MerchantShell());

      // Customer
      case RouteNames.categories:
        return MaterialPageRoute(builder: (_) => const CategoriesScreen());
      case RouteNames.notifications:
        return MaterialPageRoute(
          builder: (_) => const ConsumerNotificationsScreen(),
        );
      case RouteNames.settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      case RouteNames.dealDetail:
        final dealId = (settings.arguments as String?) ?? '';
        return MaterialPageRoute(
          builder: (_) => DealDetailsScreen(dealId: dealId),
        );

      // Merchant onboarding / subscription
      case RouteNames.merchantKyc:
        return MaterialPageRoute(builder: (_) => const MerchantKycScreen());
      case RouteNames.merchantPlans:
        return MaterialPageRoute(builder: (_) => const PlansScreen());
      case RouteNames.merchantPayment:
        return MaterialPageRoute(builder: (_) => const PaymentScreen());
      case RouteNames.merchantNotifications:
        return MaterialPageRoute(
          builder: (_) => const BusinessNotificationsScreen(),
        );
      case RouteNames.merchantSettings:
        return MaterialPageRoute(
          builder: (_) => const MerchantSettingsScreen(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
