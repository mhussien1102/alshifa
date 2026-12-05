import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';

class CardPhotoTile extends StatelessWidget {
  final String label;
  final bool uploaded;
  final VoidCallback onTap;

  const CardPhotoTile({
    super.key,
    required this.label,
    required this.uploaded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      label: uploaded ? '$label، تم الرفع' : label,
      child: Material(
        color: uploaded ? AppColors.primaryDark : AppColors.primaryTintLight,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusField + 2),
          side: uploaded
              ? BorderSide.none
              : const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 118,
            child: uploaded
                ? Stack(
                    children: [
                      Center(
                        child: Icon(
                          LucideIcons.idCard,
                          size: 40,
                          color: Colors.white.withValues(alpha: 0.6),
                        ),
                      ),
                      PositionedDirectional(
                        end: AppSizes.sm,
                        top: AppSizes.sm,
                        child: Container(
                          width: 26,
                          height: 26,
                          decoration: BoxDecoration(
                            color: AppColors.success,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(
                            LucideIcons.check,
                            size: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      PositionedDirectional(
                        start: AppSizes.md,
                        bottom: AppSizes.sm + 2,
                        child: Text(
                          label,
                          style: textTheme.labelLarge?.copyWith(
                            fontSize: 13,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(LucideIcons.camera, size: 26, color: AppColors.primary),
                      const SizedBox(height: 6),
                      Text(
                        label,
                        style: textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
