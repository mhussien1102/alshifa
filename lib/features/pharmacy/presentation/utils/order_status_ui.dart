import 'package:flutter/widgets.dart';

import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/order_summary.dart';

extension OrderStatusUi on OrderStatus {
  String get label => switch (this) {
        OrderStatus.preparing => 'قيد التجهيز',
        OrderStatus.onTheWay => 'في الطريق',
        OrderStatus.delivered => 'تم التوصيل',
        OrderStatus.cancelled => 'ملغي',
      };

  Color get background => switch (this) {
        OrderStatus.preparing => AppColors.warningBg,
        OrderStatus.onTheWay => AppColors.primaryTint,
        OrderStatus.delivered => AppColors.success.withValues(alpha: 0.12),
        OrderStatus.cancelled => AppColors.error.withValues(alpha: 0.1),
      };

  Color get color => switch (this) {
        OrderStatus.preparing => AppColors.warningText,
        OrderStatus.onTheWay => AppColors.primary,
        OrderStatus.delivered => const Color(0xFF1E6B42),
        OrderStatus.cancelled => AppColors.error,
      };

  double? get progress => switch (this) {
        OrderStatus.preparing => 0.33,
        OrderStatus.onTheWay => 0.66,
        _ => null,
      };
}
