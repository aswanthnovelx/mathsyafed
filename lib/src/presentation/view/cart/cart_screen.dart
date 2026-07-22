import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:delivery/src/core/widgets/frequently_bought_together.dart';
import 'package:delivery/src/presentation/controller/cart_controller.dart';
import 'package:delivery/src/presentation/view/checkout/checkout_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({required this.onContinueOrdering, super.key});

  final VoidCallback onContinueOrdering;

  CartController _controller() {
    if (Get.isRegistered<CartController>()) {
      return Get.find<CartController>();
    }
    return Get.put<CartController>(CartController());
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller();
    return Obx(
      () => Scaffold(
        backgroundColor: AppColors.background,
        appBar: CommonAppBar(title: 'My Cart', onBack: onContinueOrdering),
        body: SafeArea(
          top: false,
          child: controller.items.isEmpty
              ? const _EmptyCart()
              : _FilledCart(controller: controller),
        ),
      ),
    );
  }
}

// ── Filled Cart ───────────────────────────────────────────────────────────────
class _FilledCart extends StatelessWidget {
  const _FilledCart({required this.controller});

  final CartController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
            children: [
              // Item count summary
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  '${controller.items.length} item${controller.items.length == 1 ? '' : 's'} in cart',
                  style: TextHelper.textbutton.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textsecondary,
                  ),
                ),
              ),
              for (int index = 0; index < controller.items.length; index++) ...[
                if (index > 0) const SizedBox(height: 10),
                _CartItemCard(
                  key: Key('cartItemCard_$index'),
                  item: controller.items[index],
                  onIncrease: () => controller.increaseQuantity(index),
                  onDecrease: () => controller.decreaseQuantity(index),
                  onRemove: () => controller.removeItem(index),
                ),
              ],
              const SizedBox(height: 28),
              const FrequentlyBoughtTogether(),
              const SizedBox(height: 8),
            ],
          ),
        ),
        _CartSummary(controller: controller),
      ],
    );
  }
}

// ── Cart Summary + Checkout ───────────────────────────────────────────────────
class _CartSummary extends StatelessWidget {
  const _CartSummary({required this.controller});

  final CartController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          // Price breakdown
          _PriceRow(label: 'Subtotal', value: '₹${controller.totalAmount}'),
          const SizedBox(height: 6),
          _PriceRow(label: 'Delivery Fee', value: 'FREE', valueColor: AppColors.success),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1, color: Color(0xFFEEF2F5)),
          ),
          _PriceRow(
            label: 'Total',
            value: '₹${controller.totalAmount}',
            bold: true,
          ),
          const SizedBox(height: 16),
          // Checkout button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton(
              key: const Key('cartCheckoutButton'),
              onPressed: () => Navigator.of(context).push<void>(
                MaterialPageRoute(builder: (_) => const CheckoutScreen()),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.secondary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.flash_on_rounded, size: 18),
                  const SizedBox(width: 6),
                  Text(
                    'Proceed to Checkout',
                    style: TextHelper.button2.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: .2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Obx(
                      () => Text(
                        '₹${controller.totalAmount}',
                        style: TextHelper.textbutton.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({
    required this.label,
    required this.value,
    this.bold = false,
    this.valueColor,
  });
  final String label;
  final String value;
  final bool bold;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: TextHelper.textbutton.copyWith(
            fontSize: bold ? 15 : 13,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
            color: bold ? AppColors.textPrimary : AppColors.textsecondary,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextHelper.heading3.copyWith(
            fontSize: bold ? 16 : 13,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
            color: valueColor ?? (bold ? AppColors.primary : AppColors.textPrimary),
          ),
        ),
      ],
    );
  }
}

// ── Cart Item Card ────────────────────────────────────────────────────────────
class _CartItemCard extends StatelessWidget {
  const _CartItemCard({
    required this.item,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
    super.key,
  });

  final CartItem item;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onRemove;

  Future<void> _confirmRemove(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        key: const Key('removeCartItemDialog'),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: Text(
          'Remove Item?',
          textAlign: TextAlign.center,
          style: TextHelper.heading2.copyWith(
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          'Are you sure you want to remove ${item.name} from your cart?',
          textAlign: TextAlign.center,
          style: TextHelper.textbutton.copyWith(
            fontSize: 13,
            fontWeight: FontWeight.w400,
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          OutlinedButton(
            key: const Key('cancelRemoveCartItemButton'),
            onPressed: () => Navigator.of(dialogContext).pop(false),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: const BorderSide(color: AppColors.primary),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('Cancel'),
          ),
          FilledButton(
            key: const Key('confirmRemoveCartItemButton'),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('Remove'),
          ),
        ],
      ),
    );

    if (confirmed == true) onRemove();
  }

  @override
  Widget build(BuildContext context) {
    final variationText = [
      if (item.cutVariation.isNotEmpty) item.cutVariation,
      if (item.weightVariation.isNotEmpty) item.weightVariation,
    ].join(' • ');

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEEF2F5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Image
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(14),
            ),
            child: Image.asset(
              item.image,
              width: 90,
              height: 90,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          // Info
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 12, 0, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextHelper.heading3.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      height: 1.3,
                    ),
                  ),
                  if (variationText.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      variationText,
                      style: TextHelper.textbutton.copyWith(
                        fontSize: 11,
                        color: AppColors.textsecondary,
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        '₹${item.price}',
                        style: TextHelper.heading3.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                      ),
                      const Spacer(),
                      // Quantity controller
                      Container(
                        height: 30,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: .08),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.primary.withValues(alpha: .2),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _QuantityButton(
                              key: Key('decreaseCartItem_${item.name}'),
                              icon: Icons.remove_rounded,
                              color: AppColors.primary,
                              onPressed: onDecrease,
                            ),
                            SizedBox(
                              width: 28,
                              child: Text(
                                '${item.quantity}',
                                key: Key('cartQuantity_${item.name}'),
                                textAlign: TextAlign.center,
                                style: TextHelper.textbutton.copyWith(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                            _QuantityButton(
                              key: Key('increaseCartItem_${item.name}'),
                              icon: Icons.add_rounded,
                              color: AppColors.primary,
                              onPressed: onIncrease,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Delete button
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              key: Key('removeCartItem_${item.name}'),
              tooltip: 'Remove ${item.name}',
              onPressed: () => _confirmRemove(context),
              visualDensity: VisualDensity.compact,
              icon: Icon(
                Icons.delete_outline_rounded,
                size: 22,
                color: AppColors.error.withValues(alpha: .7),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Quantity Button ───────────────────────────────────────────────────────────
class _QuantityButton extends StatelessWidget {
  const _QuantityButton({
    required this.icon,
    required this.onPressed,
    required this.color,
    super.key,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: SizedBox(
        width: 30,
        height: 30,
        child: Icon(icon, size: 16, color: color),
      ),
    );
  }
}

// ── Empty Cart ────────────────────────────────────────────────────────────────
class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border, width: 2),
              ),
              child: const Icon(
                Icons.shopping_cart_outlined,
                size: 54,
                color: AppColors.textsecondary,
              ),
            ),
            const SizedBox(height: 28),
            Text(
              'Your Cart Is Empty',
              key: const Key('emptyCartMessage'),
              style: TextHelper.heading3.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Add some fresh fish or masalas\nto get started!',
              textAlign: TextAlign.center,
              style: TextHelper.textbutton.copyWith(
                fontSize: 14,
                color: AppColors.textsecondary,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
