import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/order_summary.dart';
import '../utils/order_status_ui.dart';
import 'product_image_tile.dart';

class OrderCard extends StatelessWidget {
  final OrderSummary order;
  final VoidCallback onTrack;
  final VoidCallback onCancel;
  final VoidCallback onReorder;

  const OrderCard({
    super.key,
    required this.order,
    required this.onTrack,
    required this.onCancel,
    required this.onReorder,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final status = order.status;
    final progress = status.progress;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('طلب رقم ${order.number}', style: textTheme.titleMedium?.copyWith(fontSize: 17)),
                    Text(order.placedAt, style: textTheme.bodySmall?.copyWith(fontSize: 13)),
                  ],
                ),
              ),
              StatusBadge(
                text: status.label,
                background: status.background,
                color: status.color,
              ),
            ],
          ),
          if (progress != null) ...[
            const SizedBox(height: AppSizes.md + 2),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSizes.radiusPill),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 6,
                color: status == OrderStatus.preparing
                    ? AppColors.accent
                    : AppColors.primary,
                backgroundColor: AppColors.disabledFill,
              ),
            ),
          ],
          const SizedBox(height: AppSizes.md + 2),
          Row(
            children: [
              for (final scheme in order.previews) ...[
                ProductImageTile(
                  scheme: scheme,
                  width: AppSizes.circleButton,
                  height: AppSizes.circleButton,
                  radius: AppSizes.md,
                ),
                const SizedBox(width: AppSizes.sm),
              ],
              Expanded(
                child: Text(
                  Formatters.itemsCount(order.itemsCount),
                  style: textTheme.bodyMedium?.copyWith(fontSize: 14),
                ),
              ),
              Text(
                Formatters.price(order.total),
                style: textTheme.titleMedium?.copyWith(
                  fontSize: 17,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSizes.md + 2),
          if (order.isActive)
            Row(
              children: [
                if (status == OrderStatus.preparing) ...[
                  Expanded(
                    child: CustomButton(
                      text: 'إلغاء الطلب',
                      type: CustomButtonType.danger,
                      height: AppSizes.circleButton,
                      onPressed: onCancel,
                    ),
                  ),
                  const SizedBox(width: AppSizes.sm),
                ],
                Expanded(
                  child: CustomButton(
                    text: 'تتبّع الطلب',
                    height: AppSizes.circleButton,
                    onPressed: onTrack,
                  ),
                ),
              ],
            )
          else
            CustomButton(
              text: 'إعادة الطلب',
              type: CustomButtonType.outlined,
              height: AppSizes.circleButton,
              onPressed: onReorder,
            ),
        ],
      ),
    );
  }
}
