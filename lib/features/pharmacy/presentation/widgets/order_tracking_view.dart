import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../../domain/entities/tracked_order.dart';
import '../utils/order_tracking_actions.dart';
import 'courier_card.dart';
import 'order_status_card.dart';
import 'order_summary_card.dart';
import 'order_timeline.dart';

class OrderTrackingView extends StatelessWidget {
  final TrackedOrder order;

  const OrderTrackingView({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.screenPadding,
        AppSizes.xxl,
        AppSizes.screenPadding,
        AppSizes.xxl,
      ),
      children: [
        const SubPageHeader(title: 'تتبّع الطلب'),
        const SizedBox(height: AppSizes.lg),
        OrderStatusCard(order: order),
        const SizedBox(height: AppSizes.md + 2),
        OrderTimeline(steps: order.steps, currentStep: order.currentStep),
        const SizedBox(height: AppSizes.md + 2),
        CourierCard(
          name: order.courierName,
          onCall: () => callCourier(context, order.courierPhone),
        ),
        const SizedBox(height: AppSizes.xl),
        const SectionTitle('ملخص الطلب'),
        const SizedBox(height: AppSizes.sm + 2),
        OrderSummaryCard(order: order),
        const SizedBox(height: AppSizes.md),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 2),
              child: Icon(LucideIcons.mapPin, size: 18, color: AppColors.primary),
            ),
            const SizedBox(width: AppSizes.sm + 2),
            Expanded(
              child: Text(
                order.address,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontSize: 14),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
