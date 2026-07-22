import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/utils/helper/app_toast.dart';
import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/core/widgets/frequently_bought_together.dart';
import 'package:delivery/src/core/widgets/rating_stars.dart';
import 'package:delivery/src/presentation/controller/cart_controller.dart';
import 'package:delivery/src/presentation/controller/food_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FoodDetailScreen extends GetView<FoodDetailController> {
  const FoodDetailScreen({super.key});

  CartController _cart() => Get.isRegistered<CartController>()
      ? Get.find<CartController>()
      : Get.put<CartController>(CartController(), permanent: true);

  void _addToCart() {
    final cart = _cart();
    cart.addItem(
      name: controller.food.name,
      image: controller.food.image,
      price: controller.currentPrice,
      cutVariation: controller.selectedCut.value,
      weightVariation: controller.selectedWeight.value,
    );
    AppToast.success('Added to cart', '${controller.food.name} added to cart');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            // ── Hero Image AppBar ─────────────────────────────────────
            SliverAppBar(
              expandedHeight: 260,
              pinned: true,
              backgroundColor: Colors.white,
              leading: Padding(
                padding: const EdgeInsets.all(8),
                child: Material(
                  color: Colors.white,
                  shape: const CircleBorder(),
                  elevation: 2,
                  shadowColor: Colors.black.withValues(alpha: .1),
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
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(controller.food.image, fit: BoxFit.cover),
                    // Bottom gradient
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.white.withValues(alpha: .9),
                          ],
                          stops: const [0.5, 1],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Content ───────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name + Price row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            controller.food.name,
                            style: TextHelper.heading3.copyWith(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                              height: 1.3,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Obx(
                          () => Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '₹ ${controller.currentPrice}',
                                style: TextHelper.heading3.copyWith(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        RatingStars(rating: controller.food.rating, size: 15),
                        const SizedBox(width: 8),
                        Text(
                          '(${controller.food.rating})',
                          style: TextHelper.textbutton.copyWith(
                            fontSize: 13,
                            color: AppColors.textsecondary,
                          ),
                        ),
                        const Spacer(),
                        _FreshBadge(),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Divider
                    const Divider(color: Color(0xFFEEF2F5)),
                    const SizedBox(height: 16),

                    // Description
                    Text(
                      'Description',
                      style: TextHelper.heading3.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Freshly caught and delivered to your doorstep. Perfect for curries, frying, or grilling. Cleaned and processed according to industry standards for the best taste and hygiene.',
                      style: TextHelper.textbutton.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        height: 1.6,
                        color: AppColors.textsecondary,
                      ),
                    ),

                    // ── Customizations ──────────────────────────────
                    if (controller.availableCuts.isNotEmpty) ...[
                      const SizedBox(height: 20),
                      const Divider(color: Color(0xFFEEF2F5)),
                      const SizedBox(height: 16),
                      _SectionLabel(label: 'Cut Type'),
                      const SizedBox(height: 10),
                      Obx(
                        () => Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: controller.availableCuts.entries.map((
                            entry,
                          ) {
                            final cut = entry.key;
                            final price = entry.value;
                            final label = price > 0 ? '$cut (+₹$price)' : cut;
                            final selected =
                                controller.selectedCut.value == cut;
                            return _OptionChip(
                              label: label,
                              selected: selected,
                              onTap: () => controller.selectCut(cut),
                            );
                          }).toList(),
                        ),
                      ),
                    ],

                    // ── Weight ──────────────────────────────────────
                    const SizedBox(height: 20),
                    const Divider(color: Color(0xFFEEF2F5)),
                    const SizedBox(height: 16),
                    _SectionLabel(label: 'Select Weight'),
                    const SizedBox(height: 10),
                    Obx(
                      () => Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: controller.availableWeights.entries.map((
                          entry,
                        ) {
                          final weight = entry.key;
                          final price = entry.value;
                          final selected =
                              controller.selectedWeight.value == weight;
                          return _WeightChip(
                            weight: weight,
                            price: price,
                            selected: selected,
                            onTap: () => controller.selectWeight(weight),
                          );
                        }).toList(),
                      ),
                    ),

                    // ── Frequently Bought Together ───────────────────
                    const SizedBox(height: 28),
                    const Divider(color: Color(0xFFEEF2F5)),
                    const SizedBox(height: 20),
                    const FrequentlyBoughtTogether(),

                    // ── Action Buttons ───────────────────────────────
                    const SizedBox(height: 28),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            key: const Key('addToCartButton'),
                            onPressed: _addToCart,
                            icon: const Icon(
                              Icons.shopping_cart_outlined,
                              size: 18,
                            ),
                            label: const Text('Add to Cart'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.primary,
                              side: const BorderSide(
                                color: AppColors.primary,
                                width: 1.5,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              textStyle: TextHelper.button2.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () =>
                                Get.toNamed<void>(AppRoutes.checkout),
                            icon: const Icon(Icons.flash_on_rounded, size: 18),
                            label: const Text('Order Now'),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.secondary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              textStyle: TextHelper.button2.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Fresh Badge ───────────────────────────────────────────────────────────────
class _FreshBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.successLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.success.withValues(alpha: .3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
              color: AppColors.success,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            'Fresh',
            style: TextHelper.textbutton.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.success,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Section Label ─────────────────────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextHelper.heading3.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
    );
  }
}

// ── Option Chip ───────────────────────────────────────────────────────────────
class _OptionChip extends StatelessWidget {
  const _OptionChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.secondary : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? AppColors.secondary : AppColors.border,
            width: 1.5,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.secondary.withValues(alpha: .25),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [],
        ),
        child: Text(
          label,
          style: TextHelper.textbutton.copyWith(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}

// ── Weight Chip ───────────────────────────────────────────────────────────────
class _WeightChip extends StatelessWidget {
  const _WeightChip({
    required this.weight,
    required this.price,
    required this.selected,
    required this.onTap,
  });
  final String weight;
  final int price;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
            width: 1.5,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: .25),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [],
        ),
        child: Column(
          children: [
            Text(
              weight,
              style: TextHelper.textbutton.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '₹$price',
              style: TextHelper.textbutton.copyWith(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: selected
                    ? Colors.white.withValues(alpha: .85)
                    : AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
