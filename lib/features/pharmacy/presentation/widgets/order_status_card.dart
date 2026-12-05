import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../domain/entities/tracked_order.dart';

class OrderStatusCard extends StatelessWidget {
  final TrackedOrder order;

  const OrderStatusCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSizes.lg + 2),
      decoration: BoxDecoration(
        color: AppColors.primaryDark,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
      ),
      child: Row(
        children: [
          Container(
            width: AppSizes.emergencyButton,
            height: AppSizes.emergencyButton,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(AppSizes.radiusField),
            ),
            child: const Icon(LucideIcons.truck, size: 26, color: Colors.white),
          ),
          const SizedBox(width: AppSizes.md + 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'طلب رقم ${order.number}',
                  style: textTheme.bodySmall?.copyWith(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.75),
                  ),
                ),
                Text(
                  order.currentLabel,
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'التوصيل المتوقع: ${order.expectedWindow}',
                  style: textTheme.bodyMedium?.copyWith(
                    fontSize: 14,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
