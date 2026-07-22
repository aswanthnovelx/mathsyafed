import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/core/widgets/global_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: AppColors.background,
      ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 80),
                Text(
                  'Get updates on your order status',
                  style: TextHelper.heading3.copyWith(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Allow push notifications to get real-time updates\non your order status',
                  style: TextHelper.heading2.copyWith(
                    fontSize: 14,
                    color: AppColors.textsecondary,
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Icon(
                      Icons.notifications_active_rounded,
                      size: 150,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                GlobalButton(
                  label: 'Continue',
                  height: 48,
                  textStyle: TextHelper.button2,
                  onPressed: () =>
                      Get.offAllNamed<void>(AppRoutes.mainNavigation),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: OutlinedButton(
                    onPressed: () =>
                        Get.offAllNamed<void>(AppRoutes.mainNavigation),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.textPrimary,
                      side: BorderSide(
                        color: AppColors.secondary.withValues(alpha: 0.4),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(7),
                      ),
                      textStyle: TextHelper.textbutton,
                    ),
                    child: const Text('Not Now'),
                  ),
                ),
                const SizedBox(height: 28),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
