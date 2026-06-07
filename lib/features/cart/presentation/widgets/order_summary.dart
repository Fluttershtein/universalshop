import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';

class OrderSummary extends StatelessWidget {
  final int itemCount;
  final double subtotal;
  final double discount;
  final double deliveryCharges;
  final double total;

  const OrderSummary({
    super.key,
    required this.itemCount,
    required this.subtotal,
    required this.discount,
    required this.deliveryCharges,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.lightSurface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.orderSummary,
            style: AppTextStyles.heading3,
          ),
          const SizedBox(height: 16),
          _SummaryRow(
            label: AppStrings.items,
            value: itemCount.toString(),
          ),
          const SizedBox(height: 10),
          _SummaryRow(
            label: AppStrings.subtotal,
            value: '\$${subtotal.toStringAsFixed(0)}',
          ),
          const SizedBox(height: 10),
          _SummaryRow(
            label: AppStrings.discount,
            value: '\$${discount.toStringAsFixed(0)}',
          ),
          const SizedBox(height: 10),
          _SummaryRow(
            label: AppStrings.deliveryCharges,
            value: '\$${deliveryCharges.toStringAsFixed(0)}',
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: AppColors.divider),
          ),
          _SummaryRow(
            label: AppStrings.total,
            value: '\$${total.toStringAsFixed(0)}',
            isTotal: true,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isTotal;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal
              ? AppTextStyles.heading3
              : AppTextStyles.bodyRegular,
        ),
        Text(
          value,
          style: isTotal
              ? AppTextStyles.heading3.copyWith(color: AppColors.textDark)
              : AppTextStyles.bodyMedium,
        ),
      ],
    );
  }
}