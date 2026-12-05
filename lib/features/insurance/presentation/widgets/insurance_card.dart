import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/insurance_policy.dart';

class InsuranceCard extends StatelessWidget {
  final InsurancePolicy policy;
  final String holderName;
  final bool large;

  const InsuranceCard({
    super.key,
    required this.policy,
    required this.holderName,
    this.large = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final faded = Colors.white.withValues(alpha: 0.75);
    final active = policy.isActiveOn(DateTime.now());

    return Container(
      padding: EdgeInsets.all(large ? AppSizes.xxl : AppSizes.xl),
      decoration: BoxDecoration(
        color: AppColors.primaryDark,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(AppSizes.md),
                ),
                child: const Icon(
                  LucideIcons.shield,
                  size: 22,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: AppSizes.sm + 2),
              Expanded(
                child: Text(
                  policy.company,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 17,
                    color: Colors.white,
                  ),
                ),
              ),
              StatusBadge(
                text: active ? 'سارية' : 'منتهية',
                background: AppColors.surface,
                color: active ? AppColors.primaryDark : AppColors.error,
              ),
            ],
          ),
          const SizedBox(height: AppSizes.lg + 2),
          Text(
            'رقم البوليصة',
            style: textTheme.bodySmall?.copyWith(fontSize: 13, color: faded),
          ),
          Text(
            policy.policyNumber,
            textDirection: TextDirection.ltr,
            style: textTheme.titleMedium?.copyWith(
              fontSize: large ? 24 : 20,
              letterSpacing: 2,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: AppSizes.lg + 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _CardField(label: 'المؤمَّن عليه', value: holderName),
              ),
              const SizedBox(width: AppSizes.md),
              Expanded(
                child: _CardField(
                  label: 'صالحة حتى',
                  value: Formatters.date(policy.validUntil),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CardField extends StatelessWidget {
  final String label;
  final String value;

  const _CardField({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(
            fontSize: 13,
            color: Colors.white.withValues(alpha: 0.75),
          ),
        ),
        Text(
          value,
          style: textTheme.labelLarge?.copyWith(
            fontSize: 15,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
