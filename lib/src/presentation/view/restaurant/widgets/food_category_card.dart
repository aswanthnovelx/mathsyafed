import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/presentation/controller/restaurant_details_controller.dart';
import 'package:flutter/material.dart';

class FoodCategoryCard extends StatelessWidget {
  const FoodCategoryCard({required this.item, super.key, this.onTap});

  final FoodCategoryItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          // Circle image container
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: item.backgroundColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: .12),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: ClipOval(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Center(
                    child: Image.asset(item.image, fit: BoxFit.contain),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            item.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextHelper.textbutton.copyWith(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
              height: 1.25,
            ),
          ),
        ],
      ),
    );
  }
}
