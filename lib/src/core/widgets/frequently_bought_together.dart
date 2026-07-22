import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/presentation/controller/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FrequentlyBoughtTogether extends StatelessWidget {
  const FrequentlyBoughtTogether({super.key});

  @override
  Widget build(BuildContext context) {
    final masalas = [
      {
        'name': 'Fish Coconut Curry Mix (100gm)',
        'price': 60,
        'image': fishCurry,
      },
      {
        'name': 'Chilly Fish Curry Mix (100gm)',
        'price': 60,
        'image': fishCurry,
      },
      {'name': 'Fry Masala (50gm)', 'price': 30, 'image': fishCurry},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Frequently Bought Together',
          style: TextHelper.heading3.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 145,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: masalas.length,
            clipBehavior: Clip.none,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final masala = masalas[index];
              return _AddOnCard(
                name: masala['name'] as String,
                price: masala['price'] as int,
                image: masala['image'] as String,
                onAdd: () {
                  Get.find<CartController>().addItem(
                    name: masala['name'] as String,
                    image: masala['image'] as String,
                    price: masala['price'] as int,
                    cutVariation: '',
                    weightVariation: '1 Pack',
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _AddOnCard extends StatelessWidget {
  const _AddOnCard({
    required this.name,
    required this.price,
    required this.image,
    required this.onAdd,
  });

  final String name;
  final int price;
  final String image;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 125,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.secondary.withValues(alpha: .2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .03),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(
                image,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextHelper.textbutton.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '₹$price',
                style: TextHelper.heading3.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              InkWell(
                onTap: onAdd,
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.secondary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.add_rounded,
                    size: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
