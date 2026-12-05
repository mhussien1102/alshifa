import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/widgets/initial_avatar.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/upcoming_appointment.dart';

class UpcomingAppointmentCard extends StatelessWidget {
  final UpcomingAppointment appointment;
  final VoidCallback? onTap;

  const UpcomingAppointmentCard({
    super.key,
    required this.appointment,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final faded = Colors.white.withValues(alpha: 0.75);
    final doctor = appointment.doctor;

    return Material(
      color: AppColors.primaryDark,
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.circular(AppSizes.radiusCard),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.lg),
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'موعدك القادم',
                style: textTheme.bodyMedium?.copyWith(
                  fontSize: 15,
                  color: faded,
                ),
              ),
              const Spacer(),
              if (appointment.isConfirmed)
                const StatusBadge(
                  text: 'مؤكد',
                  background: AppColors.surface,
                  color: AppColors.primaryDark,
                ),
            ],
          ),
          const SizedBox(height: AppSizes.md),
          Row(
            children: [
              InitialAvatar(name: doctor.name, size: AppSizes.homeAvatar),
              const SizedBox(width: AppSizes.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleMedium?.copyWith(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      doctor.specialty,
                      style: textTheme.bodyMedium?.copyWith(
                        fontSize: 14,
                        color: faded,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSizes.md),
          Row(
            children: [
              const Icon(LucideIcons.clock, size: 18, color: Colors.white),
              const SizedBox(width: AppSizes.sm),
              Text(
                Formatters.appointmentSummary(
                  appointment.day,
                  appointment.time,
                ),
                style: textTheme.labelLarge?.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
          ),
        ),
      ),
    );
  }
}
