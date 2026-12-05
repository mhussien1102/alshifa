import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/icon_tile.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/saved_payment_method.dart';

class PaymentMethodRow extends StatelessWidget {
  final SavedPaymentMethod method;
  final VoidCallback onTap;

  const PaymentMethodRow({super.key, required this.method, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      selected: method.isDefault,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.lg,
            vertical: AppSizes.md + 2,
          ),
          child: Row(
            children: [
              IconTile(
                icon: method.type.icon,
                size: 44,
                iconSize: 22,
                background: method.type.colors.background,
                iconColor: method.type.colors.icon,
              ),
              const SizedBox(width: AppSizes.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            method.title,
                            style: textTheme.titleMedium,
                          ),
                        ),
                        if (method.isDefault) ...[
                          const SizedBox(width: AppSizes.sm),
                          const StatusBadge(text: 'الافتراضي'),
                        ],
                      ],
                    ),
                    Text(
                      method.subtitle,
                      style: textTheme.bodyMedium?.copyWith(fontSize: 13),
                    ),
                  ],
                ),
              ),
              const Icon(
                LucideIcons.chevronLeft,
                size: 20,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
