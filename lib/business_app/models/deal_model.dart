// lib/models/deal_model.dart

class DealModel {
  final String dealId;
  final String dealTitle;
  final String businessName;
  final String description;
  final String category;
  final String foodType; // 'Veg', 'Non-Veg', or 'N/A'
  final double discountPercentage;
  final double originalPrice;
  final double offerPrice;
  final DateTime startDate;
  final DateTime endDate;
  final double distance; // in km
  final String city;
  final String pincode;
  final String coverImage;
  final List<String> galleryImages;
  final bool isVeg;
  final bool isTrending;
  final int totalViews;
  final int totalLikes;
  final int availableStock;
  final DateTime createdAt;
  bool isLikedByCustomer; // Local interactive state

  DealModel({
    required this.dealId,
    required this.dealTitle,
    required this.businessName,
    required this.description,
    required this.category,
    required this.foodType,
    required this.discountPercentage,
    required this.originalPrice,
    required this.offerPrice,
    required this.startDate,
    required this.endDate,
    required this.distance,
    required this.city,
    required this.pincode,
    required this.coverImage,
    required this.galleryImages,
    required this.isVeg,
    required this.isTrending,
    this.totalViews = 0,
    this.totalLikes = 0,
    required this.availableStock,
    required this.createdAt,
    this.isLikedByCustomer = false,
  });

  // Helper copyWith for updates/editing state smoothly
  DealModel copyWith({
    String? dealId,
    String? dealTitle,
    String? businessName,
    String? description,
    String? category,
    String? foodType,
    double? discountPercentage,
    double? originalPrice,
    double? offerPrice,
    DateTime? startDate,
    DateTime? endDate,
    double? distance,
    String? city,
    String? pincode,
    String? coverImage,
    List<String>? galleryImages,
    bool? isVeg,
    bool? isTrending,
    int? totalViews,
    int? totalLikes,
    int? availableStock,
    DateTime? createdAt,
    bool? isLikedByCustomer,
  }) {
    return DealModel(
      dealId: dealId ?? this.dealId,
      dealTitle: dealTitle ?? this.dealTitle,
      businessName: businessName ?? this.businessName,
      description: description ?? this.description,
      category: category ?? this.category,
      foodType: foodType ?? this.foodType,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      originalPrice: originalPrice ?? this.originalPrice,
      offerPrice: offerPrice ?? this.offerPrice,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      distance: distance ?? this.distance,
      city: city ?? this.city,
      pincode: pincode ?? this.pincode,
      coverImage: coverImage ?? this.coverImage,
      galleryImages: galleryImages ?? this.galleryImages,
      isVeg: isVeg ?? this.isVeg,
      isTrending: isTrending ?? this.isTrending,
      totalViews: totalViews ?? this.totalViews,
      totalLikes: totalLikes ?? this.totalLikes,
      availableStock: availableStock ?? this.availableStock,
      createdAt: createdAt ?? this.createdAt,
      isLikedByCustomer: isLikedByCustomer ?? this.isLikedByCustomer,
    );
  }
}
