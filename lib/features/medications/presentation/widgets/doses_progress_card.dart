import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';

class DosesProgressCard extends StatelessWidget {
  final int taken;
  final int total;
  final String? nextTime;

  const DosesProgressCard({
    super.key,
    required this.taken,
    required this.total,
    this.nextTime,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final muted = Colors.white.withValues(alpha: 0.8);

    return Container(
      padding: const EdgeInsets.all(AppSizes.lg + 2),
      decoration: BoxDecoration(
        color: AppColors.primaryDark,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'جرعات النهارده',
                  style: textTheme.labelLarge?.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: muted,
                  ),
                ),
              ),
              Text(
                '${Formatters.digits(taken)} من ${Formatters.digits(total)}',
                style: textTheme.titleMedium?.copyWith(
                  fontSize: 15,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSizes.md),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.radiusPill),
            child: LinearProgressIndicator(
              value: total == 0 ? 0 : taken / total,
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.15),
              color: AppColors.accent,
            ),
          ),
          const SizedBox(height: AppSizes.md),
          Text(
            nextTime == null
                ? 'خلصت كل جرعات النهارده'
                : 'الجرعة الجاية الساعة $nextTime',
            style: textTheme.bodyMedium?.copyWith(color: muted),
          ),
        ],
      ),
    );
  }
}
