import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../domain/entities/doctor_profile.dart';

class DoctorStatsRow extends StatelessWidget {
  final DoctorProfile profile;

  const DoctorStatsRow({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatTile(
            value: '${Formatters.digits(profile.experienceYears)}+',
            label: 'سنين الخبرة',
          ),
        ),
        const SizedBox(width: AppSizes.sm + 2),
        Expanded(
          child: _StatTile(
            value: '${Formatters.digits(profile.patientsCount)}+',
            label: 'مريض',
          ),
        ),
        const SizedBox(width: AppSizes.sm + 2),
        Expanded(
          child: _StatTile(
            value: '${Formatters.digits(profile.consultationMinutes)} د',
            label: 'مدة الكشف',
          ),
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  final String value;
  final String label;

  const _StatTile({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: AppSizes.md,
        horizontal: AppSizes.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusField + 2),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: textTheme.titleMedium?.copyWith(
              fontSize: 18,
              color: AppColors.primary,
            ),
          ),
          Text(label, style: textTheme.bodySmall?.copyWith(fontSize: 13)),
        ],
      ),
    );
  }
}
