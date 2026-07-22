import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/core/widgets/rating_stars.dart';
import 'package:delivery/src/presentation/controller/cart_controller.dart';
import 'package:delivery/src/presentation/controller/home_controller.dart';
import 'package:delivery/src/presentation/controller/restaurant_details_controller.dart';
import 'package:delivery/src/presentation/controller/food_detail_controller.dart';
import 'package:delivery/src/presentation/view/cart/cart_added_bar.dart';
import 'package:delivery/src/presentation/view/restaurant/widgets/food_category_card.dart';
import 'package:delivery/src/presentation/view/restaurant/widgets/popular_dish_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RestaurantDetailsScreen extends GetView<RestaurantDetailsController> {
  const RestaurantDetailsScreen({super.key});

  void _openCart() {
    if (Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().selectNavigationItem(1);
      Get.until(
        (route) =>
            route.settings.name == AppRoutes.mainNavigation || route.isFirst,
      );
      return;
    }
    Get.offAllNamed<void>(AppRoutes.mainNavigation, arguments: 1);
  }

  @override
  Widget build(BuildContext context) {
    final cart = Get.isRegistered<CartController>()
        ? Get.find<CartController>()
        : Get.put<CartController>(CartController(), permanent: true);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        top: false,
        child: CustomScrollView(
          slivers: [
            // ── Collapsible Hero AppBar ──────────────────────────────
            SliverAppBar(
              expandedHeight: 200,
              pinned: true,
              backgroundColor: AppColors.primary,
              leading: Padding(
                padding: const EdgeInsets.all(8),
                child: Material(
                  color: Colors.white,
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: Get.back,
                    child: const Icon(
                      Icons.arrow_back_rounded,
                      size: 20,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
              title: Text(
                controller.restaurant.name,
                style: TextHelper.heading3.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      controller.restaurant.image,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            AppColors.primary.withValues(alpha: .85),
                          ],
                          stops: const [0.4, 1],
                        ),
                      ),
                    ),
                    // Vendor info overlay at the bottom
                    Positioned(
                      left: 18,
                      right: 18,
                      bottom: 16,
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  controller.restaurant.name,
                                  style: TextHelper.heading3.copyWith(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.place_rounded,
                                      size: 13,
                                      color: Colors.white70,
                                    ),
                                    const SizedBox(width: 3),
                                    Text(
                                      '${controller.restaurant.distance}  •  5–10 mins',
                                      style: TextHelper.textbutton.copyWith(
                                        fontSize: 12,
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          RatingStars(
                            rating: controller.restaurant.rating,
                            size: 14,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Status Badges ────────────────────────────────────────
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.fromLTRB(18, 14, 18, 8),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: const [
                      _InfoBadge(
                        icon: Icons.verified_rounded,
                        label: 'FSSAI Certified',
                        color: Color(0xFF00A86B),
                      ),
                      SizedBox(width: 8),
                      _InfoBadge(
                        icon: Icons.local_shipping_rounded,
                        label: 'Free above ₹499',
                        color: Color(0xFF0077B6),
                      ),
                      SizedBox(width: 8),
                      _InfoBadge(
                        icon: Icons.water_drop_rounded,
                        label: 'Freshly Caught',
                        color: Color(0xFF00B4D8),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── Categories ───────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 0),
                child: Row(
                  children: [
                    Container(
                      width: 4,
                      height: 20,
                      decoration: BoxDecoration(
                        color: AppColors.secondary,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Shop by Category',
                      style: TextHelper.heading3.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 0),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final category = controller.categories[index];
                    return FoodCategoryCard(
                      item: category,
                      onTap: () => Get.toNamed<void>(
                        AppRoutes.categoryMenu,
                        arguments: category,
                      ),
                    );
                  },
                  childCount: controller.categories.length,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.82,
                ),
              ),
            ),

            // ── Popular Picks ─────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 24, 18, 0),
                child: Row(
                  children: [
                    Container(
                      width: 4,
                      height: 20,
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Popular Picks',
                      style: TextHelper.heading3.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 32),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final dish = controller.popularDishes[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: PopularDishCard(
                        dish: dish,
                        onTap: () => Get.toNamed<void>(
                          AppRoutes.foodDetail,
                          arguments: FoodDetailArguments(
                            name: dish.name,
                            image: dish.image,
                            price: dish.price,
                            rating: dish.rating,
                          ),
                        ),
                      ),
                    );
                  },
                  childCount: controller.popularDishes.length,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => CartAddedBar(itemCount: cart.itemCount, onViewDetail: _openCart),
      ),
    );
  }
}

// ── Info Badge ────────────────────────────────────────────────────────────────
class _InfoBadge extends StatelessWidget {
  const _InfoBadge({
    required this.icon,
    required this.label,
    required this.color,
  });
  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: .3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextHelper.textbutton.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
