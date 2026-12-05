import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/initial_avatar.dart';
import '../../../../core/widgets/tinted_icon_button.dart';

class CourierCard extends StatelessWidget {
  final String name;
  final VoidCallback onCall;

  const CourierCard({super.key, required this.name, required this.onCall});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.lg,
        vertical: AppSizes.md + 2,
      ),
      child: Row(
        children: [
          InitialAvatar(name: name, size: AppSizes.homeAvatar),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: textTheme.titleMedium),
                Text(
                  'مندوب التوصيل',
                  style: textTheme.bodySmall?.copyWith(fontSize: 13),
                ),
              ],
            ),
          ),
          TintedIconButton(
            icon: LucideIcons.phone,
            tooltip: 'اتصال بالمندوب',
            onPressed: onCall,
            background: AppColors.primary,
            color: Colors.white,
          ),
        ],
      ),
    );
  }
}
