import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/presentation/controller/home_controller.dart';
import 'package:delivery/src/presentation/view/home/widgets/restaurant_card.dart';
import 'package:delivery/src/presentation/view/profile/saved_addresses_screen.dart';
import 'package:delivery/src/presentation/view/restaurant/restaurant_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;

    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        // ── Hero Header ──────────────────────────────────────────────
        SliverToBoxAdapter(
          child: Container(
            padding: EdgeInsets.fromLTRB(20, topPadding + 16, 20, 20),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0077B6), Color(0xFF00B4D8), Color(0xFF48CAE4)],
                stops: [0, .55, 1],
              ),
            ),
            child: Column(
              children: [
                // Top row – location + notification
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).push<void>(
                        MaterialPageRoute(
                          builder: (_) => const SavedAddressesScreen(),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: .2),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.location_on_rounded,
                              size: 14,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Deliver to',
                                style: TextHelper.textbutton.copyWith(
                                  fontSize: 11,
                                  color: Colors.white.withValues(alpha: .75),
                                ),
                              ),
                              Row(
                                children: [
                                  Text(
                                    'Trivandrum, Kerala',
                                    style: TextHelper.textbutton.copyWith(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(width: 2),
                                  const Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    size: 15,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .2),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        key: const Key('homeNotificationsButton'),
                        onPressed: () =>
                            Get.toNamed<void>(AppRoutes.orderNotifications),
                        padding: const EdgeInsets.all(8),
                        constraints: const BoxConstraints.tightFor(
                          width: 38,
                          height: 38,
                        ),
                        icon: const Icon(
                          Icons.notifications_none_rounded,
                          size: 22,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                // Greeting
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Fresh catch, right at\nyour doorstep 🐟',
                    style: TextHelper.heading3.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      height: 1.3,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Search Bar
                _SearchField(controller: controller),
              ],
            ),
          ),
        ),

        // ── Promo Banner ─────────────────────────────────────────────
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
          sliver: SliverToBoxAdapter(
            child: Container(
              height: 110,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: [Color(0xFF0077B6), Color(0xFF00B4D8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0077B6).withValues(alpha: .3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 0, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: .25),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'TODAY\'S SPECIAL',
                              style: TextHelper.textbutton.copyWith(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Free delivery on\norders above ₹499',
                            style: TextHelper.heading3.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  ClipRRect(
                    borderRadius: const BorderRadius.horizontal(
                      right: Radius.circular(16),
                    ),
                    child: Image.asset(
                      seafish,
                      width: 110,
                      height: 110,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // ── Quick Category Chips ──────────────────────────────────────
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 20, 0, 0),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Browse',
                  style: TextHelper.heading3.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _QuickChip(label: '🐟 Fresh Fish', color: const Color(0xFFE3F5FF)),
                      _QuickChip(label: '🦐 Prawns', color: const Color(0xFFFFEFE5)),
                      _QuickChip(label: '🫙 Pickles', color: const Color(0xFFE8FFE8)),
                      _QuickChip(label: '🌶 Masalas', color: const Color(0xFFFFEDE5)),
                      _QuickChip(label: '🐟 Dried Fish', color: const Color(0xFFFFF8E0)),
                      const SizedBox(width: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // ── Nearby Stalls ─────────────────────────────────────────────
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
          sliver: SliverToBoxAdapter(
            child: _SectionTitle(
              title: 'Nearby Stalls',
              trailing: TextButton(
                onPressed: () => Navigator.of(context).push<void>(
                  MaterialPageRoute(
                    builder: (_) => RestaurantListScreen(
                      title: 'Nearby Stalls',
                      restaurants: controller.nearbyRestaurants,
                    ),
                  ),
                ),
                child: Text(
                  'See All',
                  style: TextHelper.textbutton.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: RestaurantCard(
                  restaurant: controller.nearbyRestaurants[index],
                  onTap: () => Get.toNamed(
                    AppRoutes.restaurantDetails,
                    arguments: controller.nearbyRestaurants[index],
                  ),
                ),
              ),
              childCount: controller.nearbyRestaurants.length,
            ),
          ),
        ),

        // ── Popular Stalls ────────────────────────────────────────────
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
          sliver: SliverToBoxAdapter(
            child: _SectionTitle(
              title: 'Popular Stalls',
              trailing: TextButton(
                onPressed: () => Navigator.of(context).push<void>(
                  MaterialPageRoute(
                    builder: (_) => RestaurantListScreen(
                      title: 'Popular Stalls',
                      restaurants: controller.popularRestaurants,
                    ),
                  ),
                ),
                child: Text(
                  'See All',
                  style: TextHelper.textbutton.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: RestaurantCard(
                  restaurant: controller.popularRestaurants[index],
                  onTap: () => Get.toNamed(
                    AppRoutes.restaurantDetails,
                    arguments: controller.popularRestaurants[index],
                  ),
                ),
              ),
              childCount: controller.popularRestaurants.length,
            ),
          ),
        ),
      ],
    );
  }
}

// ── Quick Chip ───────────────────────────────────────────────────────────────
class _QuickChip extends StatelessWidget {
  const _QuickChip({required this.label, required this.color});
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Text(
        label,
        style: TextHelper.textbutton.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}

// ── Search Field ─────────────────────────────────────────────────────────────
class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller});
  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: TextField(
        controller: controller.searchController,
        onChanged: controller.onSearchChanged,
        style: TextHelper.textbutton.copyWith(fontSize: 14),
        decoration: InputDecoration(
          hintText: 'Search fish, masalas, stalls...',
          hintStyle: TextHelper.textbutton.copyWith(
            color: AppColors.textsecondary,
            fontSize: 13,
          ),
          filled: true,
          fillColor: Colors.white,
          prefixIcon: const Icon(
            Icons.search_rounded,
            size: 20,
            color: AppColors.textsecondary,
          ),
          suffixIcon: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.tune_rounded, size: 17, color: Colors.white),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}

// ── Section Title ─────────────────────────────────────────────────────────────
class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.trailing});
  final String title;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextHelper.heading3.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        trailing,
      ],
    );
  }
}
