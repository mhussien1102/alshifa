import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/icon_tile.dart';

class FollowUpCard extends StatelessWidget {
  final VoidCallback onBook;

  const FollowUpCard({super.key, required this.onBook});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: AppColors.warningBg,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
      ),
      child: Row(
        children: [
          const IconTile(
            icon: LucideIcons.calendarClock,
            size: 44,
            iconSize: 22,
            background: AppColors.surface,
            iconColor: AppColors.warningText,
          ),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  // TODO: ميعاد المتابعة من تقرير الطبيب.
                  'متابعة [بعد المدة اللي حددها الطبيب]',
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 15,
                    color: AppColors.warningText,
                  ),
                ),
                Text(
                  'احجز موعد المتابعة من دلوقتي',
                  style: textTheme.bodyMedium?.copyWith(
                    fontSize: 13,
                    color: AppColors.warningText,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSizes.sm),
          ElevatedButton(
            onPressed: onBook,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.warningText,
              minimumSize: const Size(0, 38),
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.md + 2),
              shape: const StadiumBorder(),
              textStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            child: const Text('احجز'),
          ),
        ],
      ),
    );
  }
}
