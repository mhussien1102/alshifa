import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../domain/entities/medical_record.dart';
import '../utils/medical_record_ui.dart';

class RecordIcon extends StatelessWidget {
  final RecordCategory category;
  final bool ready;

  const RecordIcon({super.key, required this.category, required this.ready});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.recordIcon,
      height: AppSizes.recordIcon,
      decoration: BoxDecoration(
        color: ready ? AppColors.primaryTint : AppColors.warningBg,
        borderRadius: BorderRadius.circular(AppSizes.radiusField),
      ),
      child: Icon(
        category.icon,
        size: 24,
        color: ready ? AppColors.primary : AppColors.warningText,
      ),
    );
  }
}
