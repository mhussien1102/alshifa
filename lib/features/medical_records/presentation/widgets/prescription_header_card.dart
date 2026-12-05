import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/widgets/initial_avatar.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/medical_record.dart';
import '../../domain/entities/prescription.dart';

class PrescriptionHeaderCard extends StatelessWidget {
  final MedicalRecord record;
  final Prescription? prescription;

  const PrescriptionHeaderCard({
    super.key,
    required this.record,
    this.prescription,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final prescription = this.prescription;
    final valid = prescription?.isValidOn(DateTime.now()) ?? true;
    final doctorName = record.doctorName;

    return Container(
      padding: const EdgeInsets.all(AppSizes.lg + 2),
      decoration: BoxDecoration(
        color: AppColors.primaryDark,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  record.title,
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
              StatusBadge(
                text: valid ? 'سارية' : 'منتهية',
                background: AppColors.surface,
                color: valid ? AppColors.primaryDark : AppColors.error,
              ),
            ],
          ),
          if (doctorName != null) ...[
            const SizedBox(height: AppSizes.md + 2),
            Row(
              children: [
                InitialAvatar(name: doctorName, size: AppSizes.circleButton),
                const SizedBox(width: AppSizes.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doctorName,
                        style: textTheme.labelLarge?.copyWith(
                          fontSize: 15,
                          color: Colors.white,
                        ),
                      ),
                      if (prescription != null)
                        Text(
                          prescription.doctorSpecialty,
                          style: textTheme.bodySmall?.copyWith(
                            fontSize: 13,
                            color: Colors.white.withValues(alpha: 0.75),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: AppSizes.md + 2),
          Row(
            children: [
              Expanded(
                child: _DateTile(
                  label: 'تاريخ الوصفة',
                  value: Formatters.date(record.date),
                ),
              ),
              if (prescription != null) ...[
                const SizedBox(width: AppSizes.sm),
                Expanded(
                  child: _DateTile(
                    label: 'صالحة حتى',
                    value: Formatters.date(prescription.validUntil),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _DateTile extends StatelessWidget {
  final String label;
  final String value;

  const _DateTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.md,
        vertical: AppSizes.sm + 2,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppSizes.radiusField),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: textTheme.bodySmall?.copyWith(
              color: Colors.white.withValues(alpha: 0.75),
            ),
          ),
          Text(
            value,
            style: textTheme.labelLarge?.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
