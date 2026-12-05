import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/initial_avatar.dart';
import '../../../auth/domain/entities/user_summary.dart';

class ProfileSummaryCard extends StatelessWidget {
  final UserSummary user;
  final bool compact;

  const ProfileSummaryCard({
    super.key,
    required this.user,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final nameColor = compact ? AppColors.textPrimary : Colors.white;
    final subColor = compact
        ? AppColors.textSecondary
        : Colors.white.withValues(alpha: 0.75);

    return Container(
      padding: EdgeInsets.all(compact ? AppSizes.lg : AppSizes.xl),
      decoration: BoxDecoration(
        color: compact ? AppColors.surface : AppColors.primaryDark,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: compact ? Border.all(color: AppColors.border) : null,
      ),
      child: Row(
        children: [
          InitialAvatar(
            name: user.name,
            size: compact ? AppSizes.avatar : AppSizes.logo,
          ),
          const SizedBox(width: AppSizes.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: compact ? 17 : 20,
                    color: nameColor,
                  ),
                ),
                const SizedBox(height: AppSizes.xs),
                Text(
                  'رقم الملف الطبي: ${user.fileNumber}',
                  style: textTheme.bodyMedium?.copyWith(
                    fontSize: compact ? 13 : 14,
                    color: subColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
