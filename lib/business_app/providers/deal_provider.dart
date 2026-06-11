// lib/providers/deal_provider.dart

import 'package:flutter/material.dart';
import '../models/deal_model.dart';

class DealProvider extends ChangeNotifier {
  final List<DealModel> _deals = [];

  List<DealModel> get deals => List.unmodifiable(_deals);

  DealProvider() {
    _seedMockDeals();
  }

  // --- Filtered Getters ---
  List<DealModel> get trendingDeals =>
      _deals.where((deal) => deal.isTrending).toList();

  List<DealModel> get nearbyDeals =>
      _deals.where((deal) => deal.distance <= 5.0).toList();

  List<DealModel> getRestaurantOffers() =>
      _deals.where((deal) => deal.category == 'Food & Dining').toList();

  List<DealModel> getDealsByCategory(String category) {
    return _deals.where((deal) => deal.category == category).toList();
  }

  // --- Mutations ---
  void addDeal(DealModel deal) {
    _deals.insert(0, deal); // Newest items show first
    notifyListeners();
  }

  void editDeal(DealModel updatedDeal) {
    final index = _deals.indexWhere((d) => d.dealId == updatedDeal.dealId);
    if (index != -1) {
      _deals[index] = updatedDeal;
      notifyListeners();
    }
  }

  void deleteDeal(String id) {
    _deals.removeWhere((deal) => deal.dealId == id);
    notifyListeners();
  }

  void toggleLike(String id) {
    final index = _deals.indexWhere((d) => d.dealId == id);
    if (index != -1) {
      final currentDeal = _deals[index];
      _deals[index] = currentDeal.copyWith(
        isLikedByCustomer: !currentDeal.isLikedByCustomer,
        totalLikes: currentDeal.isLikedByCustomer
            ? currentDeal.totalLikes - 1
            : currentDeal.totalLikes + 1,
      );
      notifyListeners();
    }
  }

  void incrementViews(String id) {
    final index = _deals.indexWhere((d) => d.dealId == id);
    if (index != -1) {
      _deals[index] = _deals[index].copyWith(
        totalViews: _deals[index].totalViews + 1,
      );
      notifyListeners();
    }
  }

  // --- Seed Initialization ---
  void _seedMockDeals() {
    _deals.addAll([
      DealModel(
        dealId: 'deal_1',
        dealTitle: '50% off Luxury Sunday Brunch Buffet',
        businessName: 'The Grand Pavilion',
        description:
            'Enjoy an exquisite multi-cuisine layout featuring over 45 items, mocktail bars, live pasta counters, and signature desserts.',
        category: 'Food & Dining',
        foodType: 'Veg',
        discountPercentage: 50,
        originalPrice: 1999,
        offerPrice: 999,
        startDate: DateTime.now(),
        endDate: DateTime.now().add(const Duration(days: 3)),
        distance: 1.8,
        city: 'Mumbai',
        pincode: '400001',
        coverImage:
            'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=600',
        galleryImages: [
          'https://images.unsplash.com/photo-1544025162-d76694265947?w=500',
          'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=500',
        ],
        isVeg: true,
        isTrending: true,
        totalViews: 142,
        totalLikes: 38,
        availableStock: 12,
        createdAt: DateTime.now().subtract(const Duration(hours: 4)),
      ),
      DealModel(
        dealId: 'deal_2',
        dealTitle: 'Premium Detailing & Ceramic Polish Combo',
        businessName: 'Apex Auto Spa',
        description:
            'Give your ride an immaculate look. Includes deep interior vacuuming, exterior high-gloss foam wash, dashboard dressing, and dual-layer ceramic hydrophobic protection.',
        category: 'Electronics & Gadgets',
        foodType: 'N/A',
        discountPercentage: 35,
        originalPrice: 8500,
        offerPrice: 5525,
        startDate: DateTime.now(),
        endDate: DateTime.now().add(const Duration(days: 7)),
        distance: 4.2,
        city: 'Mumbai',
        pincode: '400012',
        coverImage:
            'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?w=600',
        galleryImages: [],
        isVeg: false,
        isTrending: true,
        totalViews: 98,
        totalLikes: 19,
        availableStock: 5,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ]);
  }
}
