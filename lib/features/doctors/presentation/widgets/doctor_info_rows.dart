import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_card.dart';

class DoctorInfoRows extends StatelessWidget {
  final List<(IconData, String, String)> rows;

  const DoctorInfoRows({super.key, required this.rows});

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
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: AppColors.disabledFill),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSizes.md),
              child: Row(
                children: [
                  Icon(rows[i].$1, size: 20, color: AppColors.primary),
                  const SizedBox(width: AppSizes.md),
                  Text(
                    rows[i].$2,
                    style: textTheme.bodyMedium?.copyWith(fontSize: 15),
                  ),
                  const SizedBox(width: AppSizes.md),
                  Expanded(
                    child: Text(
                      rows[i].$3,
                      textAlign: TextAlign.end,
                      style: textTheme.labelLarge?.copyWith(fontSize: 15),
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
