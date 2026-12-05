import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../domain/entities/lab_test_result.dart';

class LabSummaryChips extends StatelessWidget {
  final LabReport report;

  const LabSummaryChips({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final normal = report.countWhere(LabValueStatus.normal);
    final abnormal = report.results.length - normal;

    return Row(
      children: [
        Expanded(
          child: _SummaryChip(
            text: '${Formatters.digits(normal)} في المعدل الطبيعي',
            background: AppColors.success.withValues(alpha: 0.12),
            color: const Color(0xFF1E6B42),
          ),
        ),
        if (abnormal > 0) ...[
          const SizedBox(width: AppSizes.sm),
          Expanded(
            child: _SummaryChip(
              text: '${Formatters.digits(abnormal)} خارج المعدل',
              background: AppColors.warningBg,
              color: AppColors.warningText,
            ),
          ),
        ],
      ],
    );
  }
}

class _SummaryChip extends StatelessWidget {
  final String text;
  final Color background;
  final Color color;

  const _SummaryChip({
    required this.text,
    required this.background,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSizes.sm + 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppSizes.radiusField),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: color,
            ),
      ),
    );
  }
}
