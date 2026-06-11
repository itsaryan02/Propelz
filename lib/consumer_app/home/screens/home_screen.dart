import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:propelz/onboarding/providers/auth_provider.dart';
import 'package:propelz/business_app/providers/deal_provider.dart';

import 'package:propelz/consumer_app/categories/categories_screen.dart';
import 'package:propelz/consumer_app/my_annoucements/my_announcements_screen.dart';
import 'package:propelz/consumer_app/post_annoucement/post_announcement_screen.dart';
import 'package:propelz/consumer_app/profile/profile_screen.dart';
import 'package:propelz/consumer_app/setting/settings_screen.dart';
import 'package:propelz/consumer_app/notifications/screens/consumer_notifications_screen.dart';
import 'package:propelz/consumer_app/home/screens/deal_details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final dealProvider = context.watch<DealProvider>();

    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 380;

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),

      /// DRAWER
      drawer: _buildDrawer(context, authProvider),

      /// BOTTOM NAVIGATION
      bottomNavigationBar: _buildBottomNavBar(),

      /// BODY
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isSmallScreen ? 14 : 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// TOP BAR
              _buildTopBar(context, authProvider, isSmallScreen),
              const SizedBox(height: 26),

              /// LOCATION CARD
              _buildLocationCard(authProvider),
              const SizedBox(height: 24),

              /// BANNER
              _buildBanner(isSmallScreen),
              const SizedBox(height: 24),

              /// SEARCH BAR
              _buildSearchBar(),
              const SizedBox(height: 30),

              /// TRENDING DEALS SECTION
              _sectionTitle(
                "Trending Deals",
                onTap: () {
                  // Navigate to all deals
                },
              ),
              const SizedBox(height: 18),
              _buildTrendingDealsSection(context, dealProvider),
              const SizedBox(height: 30),

              /// NEARBY DEALS SECTION
              _sectionTitle(
                "Nearby Offers",
                onTap: () {
                  // Navigate to nearby deals
                },
              ),
              const SizedBox(height: 18),
              _buildNearbyDealsSection(context, dealProvider),
              const SizedBox(height: 30),

              /// TOP CATEGORIES SECTION
              _sectionTitle(
                "Top Categories",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CategoriesScreen()),
                  );
                },
              ),
              const SizedBox(height: 18),
              _buildCategoriesSection(),
              const SizedBox(height: 30),

              /// FOOD DEALS SECTION
              _sectionTitle(
                "Premium Food & Dining",
                onTap: () {
                  // Navigate to food deals
                },
              ),
              const SizedBox(height: 18),
              _buildFoodDealsSection(context, dealProvider),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  /// DRAWER BUILDER
  Widget _buildDrawer(BuildContext context, AuthProvider authProvider) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            /// USER HEADER
            _buildDrawerHeader(authProvider),
            const SizedBox(height: 12),

            /// MENU ITEMS
            _buildDrawerItem(
              context,
              icon: Icons.home_outlined,
              title: "Home",
              page: const HomeScreen(),
            ),
            _buildDrawerItem(
              context,
              icon: Icons.person_outline,
              title: "Profile",
              page: const ProfileScreen(),
            ),
            _buildDrawerItem(
              context,
              icon: Icons.grid_view_outlined,
              title: "Categories",
              page: const CategoriesScreen(),
            ),
            _buildDrawerItem(
              context,
              icon: Icons.campaign_outlined,
              title: "Post Announcement",
              page: const PostAnnouncementScreen(),
            ),
            _buildDrawerItem(
              context,
              icon: Icons.notifications_none,
              title: "My Announcements",
              page: const MyAnnouncementsScreen(),
            ),
            _buildDrawerItem(
              context,
              icon: Icons.settings_outlined,
              title: "Settings",
              page: const SettingsScreen(),
            ),

            const Spacer(),

            /// LOGOUT
            _buildLogoutButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerHeader(AuthProvider authProvider) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff2196F3), Color(0xff42A5F5)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 34,
            backgroundColor: Colors.white,
            child: Text(
              authProvider.firstName.isNotEmpty
                  ? authProvider.firstName[0].toUpperCase()
                  : "U",
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "${authProvider.firstName} ${authProvider.lastName}",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            authProvider.customerMobile,
            style: const TextStyle(color: Colors.white70, fontSize: 15),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.location_on, color: Colors.white, size: 18),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  "${authProvider.city}, ${authProvider.pincode}",
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        tileColor: Colors.red.withValues(alpha: 0.08),
        leading: const Icon(Icons.logout, color: Colors.red),
        title: const Text(
          "Logout",
          style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
        ),
        onTap: () => _showLogoutDialog(context),
      ),
    );
  }

  /// BOTTOM NAV BUILDER
  Widget _buildBottomNavBar() {
    return BottomNavigationBar(
      currentIndex: 1,
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_border),
          label: "Wishlist",
        ),
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: "Profile",
        ),
      ],
    );
  }

  /// TOP BAR BUILDER
  Widget _buildTopBar(
    BuildContext context,
    AuthProvider authProvider,
    bool isSmallScreen,
  ) {
    return Row(
      children: [
        Builder(
          builder: (context) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: IconButton(
                onPressed: () => Scaffold.of(context).openDrawer(),
                icon: const Icon(Icons.menu),
              ),
            );
          },
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Hello 👋",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
              ),
              Text(
                authProvider.firstName.isEmpty
                    ? "User"
                    : authProvider.firstName,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: isSmallScreen ? 18 : 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        /// NOTIFICATION ICON
        _buildNotificationIcon(context),
      ],
    );
  }

  Widget _buildNotificationIcon(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
              ),
            ],
          ),
          child: IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ConsumerNotificationsScreen(),
                ),
              );
            },
            icon: const Icon(Icons.notifications_none),
          ),
        ),
        Positioned(
          right: 10,
          top: 10,
          child: Container(
            width: 18,
            height: 18,
            decoration: const BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text(
                "2",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// LOCATION CARD BUILDER
  Widget _buildLocationCard(AuthProvider authProvider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: Colors.blue),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              "${authProvider.street}, ${authProvider.city}",
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// BANNER BUILDER
  Widget _buildBanner(bool isSmallScreen) {
    return Container(
      height: isSmallScreen ? 160 : 190,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: const DecorationImage(
          image: NetworkImage(
            "https://images.unsplash.com/photo-1607082349566-187342175e2f",
          ),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  /// SEARCH BAR BUILDER
  Widget _buildSearchBar() {
    return TextField(
      decoration: InputDecoration(
        hintText: "Search offers, deals & shops",
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  /// SECTION TITLE BUILDER
  Widget _sectionTitle(String title, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            "See More",
            style: TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  /// TRENDING DEALS SECTION
  Widget _buildTrendingDealsSection(
    BuildContext context,
    DealProvider dealProvider,
  ) {
    final trendingList = dealProvider.trendingDeals;

    if (trendingList.isEmpty) {
      return _buildEmptyState();
    }

    return SizedBox(
      height:
          270, // FIXED: Increased height from 250 to 270 to completely prevent child vertical clipping overflows
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: trendingList.length,
        itemBuilder: (context, index) =>
            _buildDealCard(context, trendingList[index], dealProvider),
      ),
    );
  }

  /// NEARBY DEALS SECTION
  Widget _buildNearbyDealsSection(
    BuildContext context,
    DealProvider dealProvider,
  ) {
    final nearbyList = dealProvider.nearbyDeals;

    if (nearbyList.isEmpty) {
      return _buildEmptyState();
    }

    return SizedBox(
      height:
          270, // FIXED: Increased height from 250 to 270 to give cards plenty of vertical breathing room
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: nearbyList.length,
        itemBuilder: (context, index) =>
            _buildDealCard(context, nearbyList[index], dealProvider),
      ),
    );
  }

  /// FOOD DEALS SECTION
  Widget _buildFoodDealsSection(
    BuildContext context,
    DealProvider dealProvider,
  ) {
    final foodOffers = dealProvider.getRestaurantOffers();

    if (foodOffers.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: foodOffers.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) => _buildDealCard(
        context,
        foodOffers[index],
        dealProvider,
        isHorizontal: false,
      ),
    );
  }

  /// CATEGORIES SECTION
  Widget _buildCategoriesSection() {
    final categories = [
      ("Food", "https://images.unsplash.com/photo-1504674900247-0877df9cc836"),
      ("Cars", "https://images.unsplash.com/photo-1492144534655-ae79c964c9d7"),
      (
        "Fashion",
        "https://images.unsplash.com/photo-1483985988355-763728e1935b",
      ),
      (
        "Electronics",
        "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9",
      ),
    ];

    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final (title, image) = categories[index];
          return _buildCategoryCircle(title, image);
        },
      ),
    );
  }

  /// DEAL CARD BUILDER
  Widget _buildDealCard(
    BuildContext context,
    dynamic deal,
    DealProvider dealProvider, {
    bool isHorizontal = true,
  }) {
    final cardBody = Container(
      width: isHorizontal ? 260 : double.infinity,
      margin: isHorizontal ? const EdgeInsets.only(right: 16) : EdgeInsets.zero,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
                child: Image.network(
                  deal.coverImage ?? deal.image ?? "",
                  height:
                      140, // FIXED: Trimmed height from 150 to 140 for perfect cross-axis content allocation
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(height: 140, color: Colors.grey[300]);
                  },
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.orangeAccent, Colors.deepOrange],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "${deal.discountPercentage.toInt()}% OFF",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: CircleAvatar(
                  backgroundColor: Colors.white.withValues(alpha: 0.9),
                  radius: 16,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: Icon(
                      deal.isLikedByCustomer
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: Colors.red,
                      size: 18,
                    ),
                    onPressed: () {
                      dealProvider.toggleLike(deal.dealId);
                    },
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  deal.dealTitle ?? deal.title ?? "Deal",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  deal.businessName ?? "Business",
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      size: 16,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "${deal.distance?.toStringAsFixed(1) ?? '0'} km away",
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );

    return GestureDetector(
      onTap: () {
        dealProvider.incrementViews(deal.dealId);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DealDetailsScreen(dealId: deal.dealId),
          ),
        );
      },
      child: cardBody,
    );
  }

  /// CATEGORY CIRCLE BUILDER
  Widget _buildCategoryCircle(String title, String image) {
    return Padding(
      padding: const EdgeInsets.only(right: 18),
      child: Column(
        children: [
          CircleAvatar(radius: 34, backgroundImage: NetworkImage(image)),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  /// EMPTY STATE BUILDER
  Widget _buildEmptyState() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
          ),
        ],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.local_offer_outlined,
              size: 48,
              color: Colors.grey.shade300,
            ),
            const SizedBox(height: 12),
            Text(
              "No deals available",
              style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  /// DRAWER ITEM BUILDER
  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Widget page,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        leading: Icon(icon, color: Colors.blue),
        title: Text(
          title,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
        ),
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        },
      ),
    );
  }

  /// LOGOUT DIALOG
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Row(
            children: [
              Icon(Icons.logout, color: Colors.red),
              SizedBox(width: 10),
              Text("Logout"),
            ],
          ),
          content: const Text(
            "Do you want to logout from your profile?",
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                "Cancel",
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/',
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Yes, Logout",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
