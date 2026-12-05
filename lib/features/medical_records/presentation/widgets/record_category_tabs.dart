import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../domain/entities/medical_record.dart';
import '../utils/medical_record_ui.dart';

class RecordCategoryTabs extends StatelessWidget {
  final RecordCategory selected;
  final ValueChanged<RecordCategory> onSelected;

  const RecordCategoryTabs({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.xs),
      decoration: BoxDecoration(
        color: AppColors.disabledFill,
        borderRadius: BorderRadius.circular(AppSizes.radiusField),
      ),
      child: Row(
        children: [
          for (final category in RecordCategory.values)
            Expanded(
              child: _TabItem(
                label: category.label,
                selected: category == selected,
                onTap: () => onSelected(category),
              ),
            ),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TabItem({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(
      Radius.circular(AppSizes.radiusField - AppSizes.xs),
    );

    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          height: AppSizes.circleButton,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.surface : Colors.transparent,
            borderRadius: radius,
          ),
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: 16,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected
                      ? AppColors.primaryDark
                      : AppColors.textSecondary,
                ),
          ),
        ),
      ),
    );
  }
}
