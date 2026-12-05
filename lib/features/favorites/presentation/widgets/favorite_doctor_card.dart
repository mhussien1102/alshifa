import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/initial_avatar.dart';
import '../../../../core/widgets/tinted_icon_button.dart';
import '../../../doctors/domain/entities/doctor.dart';

class FavoriteDoctorCard extends StatelessWidget {
  final Doctor doctor;
  final VoidCallback onRemove;
  final VoidCallback onProfile;
  final VoidCallback onBook;

  const FavoriteDoctorCard({
    super.key,
    required this.doctor,
    required this.onRemove,
    required this.onProfile,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      child: Column(
        children: [
          Row(
            children: [
              InitialAvatar(name: doctor.name),
              const SizedBox(width: AppSizes.md + 2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor.name,
                      style: textTheme.titleMedium?.copyWith(fontSize: 17),
                    ),
                    Text(
                      doctor.specialty,
                      style: textTheme.bodyMedium?.copyWith(fontSize: 14),
                    ),
                    const SizedBox(height: AppSizes.xs),
                    Row(
                      children: [
                        const Icon(
                          LucideIcons.clock,
                          size: 16,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: AppSizes.xs + 2),
                        Flexible(
                          child: Text(
                            'أقرب موعد: ${doctor.nextSlot}',
                            style: textTheme.labelLarge?.copyWith(
                              fontSize: 13,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              TintedIconButton(
                icon: Icons.favorite_rounded,
                tooltip: 'إزالة من المفضلة',
                background: const Color(0xFFFCE3DC),
                color: AppColors.error,
                onPressed: onRemove,
              ),
            ],
          ),
          const SizedBox(height: AppSizes.md + 2),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  text: 'الملف الشخصي',
                  type: CustomButtonType.outlined,
                  height: AppSizes.circleButton,
                  onPressed: onProfile,
                ),
              ),
              const SizedBox(width: AppSizes.sm),
              Expanded(
                child: CustomButton(
                  text: 'احجز',
                  height: AppSizes.circleButton,
                  onPressed: onBook,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
