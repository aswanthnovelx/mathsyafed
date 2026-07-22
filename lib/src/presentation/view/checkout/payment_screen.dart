import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:delivery/src/presentation/view/checkout/order_success_screen.dart';
import 'package:flutter/material.dart';

enum PaymentMethod { online, cashOnDelivery }

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  PaymentMethod _selectedMethod = PaymentMethod.cashOnDelivery;

  void _selectMethod(PaymentMethod method) {
    setState(() => _selectedMethod = method);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(
        title: 'Payment',
        onBack: () => Navigator.of(context).pop(),
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _PaymentSteps(),
              const SizedBox(height: 32),
              Text(
                'Payment Method',
                style: TextHelper.heading3.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              _PaymentOption(
                key: const Key('onlinePaymentOption'),
                icon: Icons.account_balance_wallet_outlined,
                title: 'Online Transaction',
                selected: _selectedMethod == PaymentMethod.online,
                onTap: () => _selectMethod(PaymentMethod.online),
              ),
              const SizedBox(height: 12),
              _PaymentOption(
                key: const Key('cashOnDeliveryOption'),
                icon: Icons.payments_outlined,
                title: 'Cash on delivery',
                selected: _selectedMethod == PaymentMethod.cashOnDelivery,
                onTap: () => _selectMethod(PaymentMethod.cashOnDelivery),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  key: const Key('placeOrderButton'),
                  onPressed: () => Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (_) => const OrderSuccessScreen(),
                    ),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Place Order',
                    style: TextHelper.button2.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PaymentSteps extends StatelessWidget {
  const _PaymentSteps();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PaymentStep(
          icon: Icons.location_on_rounded,
          label: 'Address',
          completed: true,
        ),
        Expanded(child: _StepLine(completed: true)),
        _PaymentStep(
          icon: Icons.receipt_long_outlined,
          label: 'Order summary',
          completed: true,
        ),
        Expanded(child: _StepLine(completed: true)),
        _PaymentStep(
          icon: Icons.verified_user_outlined,
          label: 'Payment',
          active: true,
        ),
      ],
    );
  }
}

class _PaymentStep extends StatelessWidget {
  const _PaymentStep({
    required this.icon,
    required this.label,
    this.active = false,
    this.completed = false,
  });

  final IconData icon;
  final String label;
  final bool active;
  final bool completed;

  @override
  Widget build(BuildContext context) {
    final highlighted = active || completed;
    final color = highlighted ? AppColors.secondary : AppColors.textPrimary;

    return SizedBox(
      width: 76,
      child: Column(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: highlighted ? AppColors.secondary : Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: color),
            ),
            child: Icon(
              completed ? Icons.check_rounded : icon,
              size: 18,
              color: highlighted ? Colors.white : color,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            maxLines: 1,
            textAlign: TextAlign.center,
            style: TextHelper.textbutton.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _StepLine extends StatelessWidget {
  const _StepLine({this.completed = false});

  final bool completed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Container(
        height: 1,
        color: completed
            ? AppColors.secondary
            : AppColors.secondary.withValues(alpha: .35),
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  const _PaymentOption({
    required this.icon,
    required this.title,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 58,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: .04),
                blurRadius: 7,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(icon, size: 24, color: AppColors.secondary),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: TextHelper.heading3.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Semantics(
                label: '$title selected',
                checked: selected,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  width: 22,
                  height: 22,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.secondary, width: 1.5),
                  ),
                  child: DecoratedBox(
                    key: Key('paymentIndicator_$title'),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: selected
                          ? AppColors.secondary
                          : Colors.transparent,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
