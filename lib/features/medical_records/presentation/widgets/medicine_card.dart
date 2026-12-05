import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/prescription.dart';

class MedicineCard extends StatelessWidget {
  final PrescribedMedicine medicine;

  const MedicineCard({super.key, required this.medicine});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = medicine.isTablet
        ? ProductColorScheme.teal
        : ProductColorScheme.amber;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppSizes.recordIcon,
                height: AppSizes.recordIcon,
                decoration: BoxDecoration(
                  color: scheme.background,
                  borderRadius: BorderRadius.circular(AppSizes.radiusField),
                ),
                child: Icon(LucideIcons.pill, size: 24, color: scheme.icon),
              ),
              const SizedBox(width: AppSizes.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(medicine.name, style: textTheme.titleMedium),
                    Text(
                      '${medicine.form} · ${medicine.dosage}',
                      style: textTheme.bodySmall?.copyWith(fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSizes.md),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final timing in medicine.timings)
                _Tag(label: timing, highlighted: true),
              _Tag(label: medicine.duration),
            ],
          ),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String label;
  final bool highlighted;

  const _Tag({required this.label, this.highlighted = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: 4),
      decoration: BoxDecoration(
        color: highlighted ? AppColors.primaryTintLight : AppColors.disabledFill,
        borderRadius: BorderRadius.circular(AppSizes.radiusPill),
        border: highlighted
            ? Border.all(color: AppColors.primaryTintBorder)
            : null,
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontSize: 13,
              color: highlighted ? AppColors.primaryDark : AppColors.textSecondary,
            ),
      ),
    );
  }
}
