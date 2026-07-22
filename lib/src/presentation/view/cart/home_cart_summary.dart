import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/presentation/controller/cart_controller.dart';
import 'package:delivery/src/presentation/view/checkout/checkout_screen.dart';
import 'package:delivery/src/presentation/view/splash/splash_screen.dart';
import 'package:flutter/material.dart';

class HomeCartSummary extends StatelessWidget {
  const HomeCartSummary({
    required this.controller,
    required this.onViewMenu,
    super.key,
  });

  final CartController controller;
  final VoidCallback onViewMenu;

  @override
  Widget build(BuildContext context) {
    final firstItem = controller.items.first;
    final itemCount = controller.items.fold<int>(
      0,
      (total, item) => total + item.quantity,
    );

    return Container(
      key: const Key('homeCartSummary'),
      height: 88,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.fromLTRB(12, 12, 8, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .12),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 60,
              height: 60,
              child: EmbeddedSvgAsset(firstItem.image, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: FittedBox(
              alignment: Alignment.centerLeft,
              fit: BoxFit.scaleDown,
              child: SizedBox(
                width: 110,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      firstItem.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextHelper.heading3.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Quick Fish Stalls',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextHelper.textbutton.copyWith(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textsecondary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    InkWell(
                      key: const Key('homeViewFullMenuButton'),
                      onTap: onViewMenu,
                      child: Text(
                        'View Full Menu',
                        style: TextHelper.textbutton.copyWith(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          SizedBox(
            width: 104,
            height: 60,
            child: FilledButton(
              key: const Key('homeCartCheckoutButton'),
              onPressed: () => Navigator.of(context).push<void>(
                MaterialPageRoute(builder: (_) => const CheckoutScreen()),
              ),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                backgroundColor: AppColors.success,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '$itemCount ${itemCount == 1 ? 'item' : 'items'} | ₹${controller.totalAmount}',
                    maxLines: 1,
                    style: TextHelper.textbutton.copyWith(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Checkout',
                    style: TextHelper.heading3.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 3),
          IconButton(
            key: const Key('clearHomeCartButton'),
            tooltip: 'Clear cart',
            onPressed: controller.clearCart,
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(width: 32, height: 44),
            icon: const Icon(
              Icons.delete_outline_rounded,
              size: 20,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
