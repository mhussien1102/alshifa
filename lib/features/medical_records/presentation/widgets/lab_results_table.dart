import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../domain/entities/lab_test_result.dart';
import '../utils/lab_result_ui.dart';

class LabResultsTable extends StatelessWidget {
  final List<LabTestResult> results;

  const LabResultsTable({super.key, required this.results});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        side: const BorderSide(color: AppColors.border),
      ),
      child: Column(
        children: [
          Container(
            color: AppColors.disabledFill,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.lg,
              vertical: AppSizes.md,
            ),
            child: DefaultTextStyle(
              style: textTheme.labelLarge!.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary,
              ),
              child: const _TableRow(
                name: Text('الفحص'),
                value: Text('النتيجة'),
                range: Text('المعدل'),
              ),
            ),
          ),
          for (var i = 0; i < results.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: AppColors.disabledFill),
            _ResultRow(result: results[i]),
          ],
        ],
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  final LabTestResult result;

  const _ResultRow({required this.result});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isHigh = result.status == LabValueStatus.high;

    return Container(
      color: result.isAbnormal ? const Color(0xFFFFF8EA) : null,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.lg,
        vertical: AppSizes.md + 2,
      ),
      child: _TableRow(
        name: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              result.name,
              style: textTheme.labelLarge?.copyWith(fontSize: 15),
            ),
            Text(
              '${result.code} · ${result.unit}',
              textDirection: TextDirection.ltr,
              style: textTheme.bodySmall,
            ),
          ],
        ),
        value: Row(
          children: [
            Text(
              formatLabNumber(result.value),
              style: textTheme.titleMedium?.copyWith(color: result.valueColor),
            ),
            if (result.isAbnormal) ...[
              const SizedBox(width: AppSizes.xs),
              Icon(
                isHigh ? LucideIcons.arrowUp : LucideIcons.arrowDown,
                size: 14,
                color: result.valueColor,
                semanticLabel: isHigh ? 'مرتفع' : 'منخفض',
              ),
            ],
          ],
        ),
        range: Text(
          result.rangeLabel,
          style: textTheme.bodyMedium?.copyWith(fontSize: 14),
        ),
      ),
    );
  }
}

class _TableRow extends StatelessWidget {
  final Widget name;
  final Widget value;
  final Widget range;

  const _TableRow({
    required this.name,
    required this.value,
    required this.range,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 16, child: name),
        const SizedBox(width: AppSizes.sm),
        Expanded(flex: 10, child: value),
        const SizedBox(width: AppSizes.sm),
        Expanded(flex: 10, child: range),
      ],
    );
  }
}
