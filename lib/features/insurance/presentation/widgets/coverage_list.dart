import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/insurance_policy.dart';

class CoverageList extends StatelessWidget {
  final List<InsuranceCoverage> coverages;

  const CoverageList({super.key, required this.coverages});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.lg,
        vertical: AppSizes.xs,
      ),
      child: Column(
        children: [
          for (var i = 0; i < coverages.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: AppColors.disabledFill),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSizes.md),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          coverages[i].label,
                          style: textTheme.labelLarge?.copyWith(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Text(
                        '${Formatters.digits(coverages[i].percent)}٪',
                        style: textTheme.labelLarge?.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSizes.sm),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppSizes.radiusPill),
                    child: LinearProgressIndicator(
                      value: coverages[i].percent / 100,
                      minHeight: 6,
                      color: AppColors.primary,
                      backgroundColor: AppColors.disabledFill,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
