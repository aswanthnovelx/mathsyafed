import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:delivery/src/presentation/view/checkout/live_tracking_screen.dart';
import 'package:delivery/src/presentation/view/orders/view_order_screen.dart';
import 'package:flutter/material.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  static const _orders = [
    _OrderItem(
      id: 'IBQ12345',
      name: 'വനാമി ചെമ്മീൻ (Vannamei shrimp)',
      price: 565,
      image: prawns,
      status: 'Not yet delivered',
      statusColor: Color(0xFFE65487),
      date: 'Today, 1:00 PM',
      canTrack: true,
    ),
    _OrderItem(
      id: 'IBQ12346',
      name: 'നെയ്മീൻ (Seer fish) Whole',
      price: 1635,
      image: sampleFish,
      status: 'Delivered',
      statusColor: Color(0xFF46B96B),
      date: 'Yesterday, 11:45 AM',
    ),
    _OrderItem(
      id: 'IBQ12347',
      name: 'കരിമീൻ (Pearl spot)',
      price: 635,
      image: exotic,
      status: 'Cancelled',
      statusColor: Color(0xFFE65487),
      date: '2 days ago',
    ),
    _OrderItem(
      id: 'IBQ12348',
      name: 'അയല (Indian Mackerel)',
      price: 475,
      image: seafish,
      status: 'Delivered',
      statusColor: Color(0xFF46B96B),
      date: 'Last week, 5:30 PM',
    ),
    _OrderItem(
      id: 'IBQ12349',
      name: 'മത്തി (Oil Sardine)',
      price: 375,
      image: sampleFish,
      status: 'Delivered',
      statusColor: Color(0xFF46B96B),
      date: 'Last month, 11:45 AM',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(
        title: 'My Orders',
        onBack: () => Navigator.of(context).pop(),
      ),
      body: SafeArea(
        top: false,
        child: ListView.separated(
          key: const Key('myOrdersList'),
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
          itemCount: _orders.length,
          separatorBuilder: (_, _) => const SizedBox(height: 14),
          itemBuilder: (context, index) => _OrderCard(
            order: _orders[index],
            index: index,
            onView: () => Navigator.of(context).push<void>(
              MaterialPageRoute(
                builder: (_) => ViewOrderScreen(
                  orderName: _orders[index].name,
                  price: _orders[index].price,
                ),
              ),
            ),
            onTrack: _orders[index].canTrack
                ? () => Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (_) => const LiveTrackingScreen(),
                    ),
                  )
                : null,
          ),
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({
    required this.order,
    required this.index,
    required this.onView,
    this.onTrack,
  });

  final _OrderItem order;
  final int index;
  final VoidCallback onView;
  final VoidCallback? onTrack;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                width: 88,
                height: 88,
                child: Image.asset(order.image, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    order.id,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextHelper.heading2.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    order.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextHelper.textbutton.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    order.status,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextHelper.textbutton.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: order.statusColor,
                    ),
                  ),
                  Text(
                    order.date,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextHelper.textbutton.copyWith(
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textsecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '₹${order.price}',
                  style: TextHelper.heading3.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _OrderActionButton(
                      key: Key('viewOrderButton_$index'),
                      label: 'View',
                      onPressed: onView,
                      filled: true,
                    ),
                    if (onTrack != null) ...[
                      const SizedBox(height: 6),
                      _OrderActionButton(
                        key: Key('trackOrderButton_$index'),
                        label: 'Track',
                        onPressed: onTrack!,
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderActionButton extends StatelessWidget {
  const _OrderActionButton({
    required this.label,
    required this.onPressed,
    this.filled = false,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 76,
      height: 32,
      child: filled
          ? FilledButton(
              onPressed: onPressed,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.secondary,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: Text(
                label,
                style: TextHelper.textbutton.copyWith(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            )
          : OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.secondary,
                padding: EdgeInsets.zero,
                side: const BorderSide(color: AppColors.secondary, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: Text(
                label,
                style: TextHelper.textbutton.copyWith(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondary,
                ),
              ),
            ),
    );
  }
}

class _OrderItem {
  const _OrderItem({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.status,
    required this.statusColor,
    required this.date,
    this.canTrack = false,
  });

  final String id;
  final String name;
  final int price;
  final String image;
  final String status;
  final Color statusColor;
  final String date;
  final bool canTrack;
}
