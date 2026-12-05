import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';

class InvoicesSummary extends StatelessWidget {
  final num paid;
  final num due;

  const InvoicesSummary({super.key, required this.paid, required this.due});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _Box(
            label: 'مدفوع',
            value: Formatters.price(paid),
            background: AppColors.surface,
            color: AppColors.textPrimary,
            bordered: true,
          ),
        ),
        const SizedBox(width: AppSizes.sm + 2),
        Expanded(
          child: _Box(
            label: 'مستحق',
            value: Formatters.price(due),
            background: due > 0 ? const Color(0xFFFCE3DC) : AppColors.disabledFill,
            color: due > 0 ? AppColors.error : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _Box extends StatelessWidget {
  final String label;
  final String value;
  final Color background;
  final Color color;
  final bool bordered;

  const _Box({
    required this.label,
    required this.value,
    required this.background,
    required this.color,
    this.bordered = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: bordered ? Border.all(color: AppColors.border) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: textTheme.bodyMedium?.copyWith(
              fontSize: 13,
              color: bordered ? null : color,
            ),
          ),
          const SizedBox(height: AppSizes.xs),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              value,
              style: textTheme.headlineMedium?.copyWith(fontSize: 22, color: color),
            ),
          ),
        ],
      ),
    );
  }
}
