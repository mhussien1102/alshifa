import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_size.dart';

enum InfoBannerTone { info, warning }

class InfoBanner extends StatelessWidget {
  final IconData icon;
  final String text;
  final String? title;
  final InfoBannerTone tone;

  const InfoBanner({
    super.key,
    required this.icon,
    required this.text,
    this.title,
    this.tone = InfoBannerTone.info,
  });

  @override
  Widget build(BuildContext context) {
    final isInfo = tone == InfoBannerTone.info;
    final color = isInfo ? AppColors.primaryDark : AppColors.warningText;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSizes.md + 2),
      decoration: BoxDecoration(
        color: isInfo ? AppColors.primaryTintLight : AppColors.warningBg,
        borderRadius: BorderRadius.circular(AppSizes.radiusField + 2),
        border: isInfo ? Border.all(color: AppColors.primaryTintBorder) : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon, size: 20, color: color),
          ),
          const SizedBox(width: AppSizes.sm + 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null)
                  Text(
                    title!,
                    style: textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: color,
                    ),
                  ),
                Text(
                  text,
                  style: textTheme.bodyMedium?.copyWith(
                    fontSize: 14,
                    color: isInfo ? AppColors.textPrimary : color,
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
