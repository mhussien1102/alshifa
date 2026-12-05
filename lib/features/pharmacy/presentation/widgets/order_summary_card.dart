import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/summary_row.dart';
import '../../domain/entities/tracked_order.dart';

class OrderSummaryCard extends StatelessWidget {
  final TrackedOrder order;

  const OrderSummaryCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          for (final line in order.lines) ...[
            SummaryRow(
              label: '${line.name} × ${Formatters.digits(line.quantity)}',
              value: Formatters.price(line.total),
            ),
            const SizedBox(height: AppSizes.sm + 2),
          ],
          SummaryRow(
            label: 'رسوم التوصيل',
            value: Formatters.price(order.deliveryFee),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppSizes.md),
            child: Divider(height: 1, color: AppColors.disabledFill),
          ),
          SummaryRow(
            label: 'الإجمالي',
            value: Formatters.price(order.total),
            emphasized: true,
          ),
        ],
      ),
    );
  }
}
