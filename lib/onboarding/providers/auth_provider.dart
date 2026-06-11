import 'package:flutter/material.dart';

enum UserRole { customer, merchant }

class AuthProvider extends ChangeNotifier {
  UserRole role = UserRole.customer;

  /// Session flags (mock-only for now; replace with real auth + persistence later)
  bool isLoggedIn = false;
  bool hasCompletedPreferences = false;

  /// Merchant enablement (gated behind KYC + plan selection)
  bool merchantKycCompleted = false;
  bool merchantPlanActive = false;

  void setRole(UserRole newRole) {
    role = newRole;
    notifyListeners();
  }

  void setLoggedIn(bool value) {
    isLoggedIn = value;
    notifyListeners();
  }

  void setCompletedPreferences(bool value) {
    hasCompletedPreferences = value;
    notifyListeners();
  }

  void setMerchantKycCompleted(bool value) {
    merchantKycCompleted = value;
    notifyListeners();
  }

  void setMerchantPlanActive(bool value) {
    merchantPlanActive = value;
    notifyListeners();
  }

  /// CUSTOMER DATA
  String customerMobile = "";
  String firstName = "";
  String lastName = "";
  String street = "";
  String city = "";
  String pincode = "";

  /// CUSTOMER PREFERENCES (v2.0 US-03)
  List<String> preferredCategories = [];
  double preferredRadiusKm = 5.0;

  /// SAVE CUSTOMER DATA
  void saveCustomerData({
    required String mobile,
    required String first,
    required String last,
    required String streetAddress,
    required String cityName,
    required String pin,
  }) {
    customerMobile = mobile;
    firstName = first;
    lastName = last;
    street = streetAddress;
    city = cityName;
    pincode = pin;

    notifyListeners();
  }

  void savePreferences({
    required List<String> categories,
    required double radiusKm,
  }) {
    preferredCategories = categories;
    preferredRadiusKm = radiusKm;
    hasCompletedPreferences = true;
    notifyListeners();
  }

  bool get canAccessMerchantMode => merchantKycCompleted && merchantPlanActive;
}
