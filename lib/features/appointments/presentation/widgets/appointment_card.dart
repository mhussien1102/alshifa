import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/initial_avatar.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/appointment.dart';
import '../utils/appointment_ui.dart';

class AppointmentCard extends StatelessWidget {
  final Appointment appointment;
  final VoidCallback onReschedule;
  final VoidCallback onCancel;
  final VoidCallback? onSummary;

  const AppointmentCard({
    super.key,
    required this.appointment,
    required this.onReschedule,
    required this.onCancel,
    this.onSummary,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final doctor = appointment.doctor;
    final status = appointment.status;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              InitialAvatar(name: doctor.name, size: AppSizes.emergencyButton),
              const SizedBox(width: AppSizes.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleMedium?.copyWith(fontSize: 17),
                    ),
                    Text(
                      doctor.specialty,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyMedium?.copyWith(fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSizes.sm),
              StatusBadge(
                text: status.label,
                background: status.background,
                color: status.color,
              ),
            ],
          ),
          const SizedBox(height: AppSizes.md + 2),
          Container(
            padding: const EdgeInsets.all(AppSizes.md),
            decoration: BoxDecoration(
              color: AppColors.primaryTintLight,
              borderRadius: BorderRadius.circular(AppSizes.radiusField),
            ),
            child: Column(
              children: [
                _InfoLine(
                  icon: LucideIcons.calendar,
                  text: Formatters.appointmentSummary(
                    appointment.day,
                    appointment.time,
                  ),
                ),
                const SizedBox(height: AppSizes.sm),
                _InfoLine(
                  icon: appointment.visitType.icon,
                  text: appointment.visitType.label,
                ),
              ],
            ),
          ),
          if (status == AppointmentStatus.completed && onSummary != null) ...[
            const SizedBox(height: AppSizes.md + 2),
            CustomButton(
              text: 'ملخص الزيارة',
              type: CustomButtonType.outlined,
              height: AppSizes.circleButton,
              onPressed: onSummary,
            ),
          ],
          if (appointment.isUpcoming) ...[
            const SizedBox(height: AppSizes.md + 2),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: 'تغيير الموعد',
                    type: CustomButtonType.outlined,
                    height: AppSizes.circleButton,
                    onPressed: onReschedule,
                  ),
                ),
                const SizedBox(width: AppSizes.sm),
                Expanded(
                  child: CustomButton(
                    text: 'إلغاء',
                    type: CustomButtonType.danger,
                    height: AppSizes.circleButton,
                    onPressed: onCancel,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoLine({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.primaryDark),
        const SizedBox(width: AppSizes.sm),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryDark,
                ),
          ),
        ),
      ],
    );
  }
}
