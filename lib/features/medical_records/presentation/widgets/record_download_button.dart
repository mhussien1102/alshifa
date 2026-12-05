import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';

class RecordDownloadButton extends StatelessWidget {
  final VoidCallback onPressed;

  const RecordDownloadButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'تحميل',
      child: Material(
        color: AppColors.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusField),
          side: const BorderSide(color: AppColors.border),
        ),
        child: InkWell(
          onTap: onPressed,
          child: const SizedBox(
            width: AppSizes.circleButton,
            height: AppSizes.circleButton,
            child: Icon(
              LucideIcons.download,
              size: 22,
              color: AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}
