import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/initial_avatar.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/tinted_icon_button.dart';
import '../../domain/entities/emergency_contact.dart';

class EmergencyContactCard extends StatelessWidget {
  final EmergencyContact contact;
  final VoidCallback onCall;
  final VoidCallback onEdit;

  const EmergencyContactCard({
    super.key,
    required this.contact,
    required this.onCall,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      child: Row(
        children: [
          InitialAvatar(name: contact.name, size: AppSizes.emergencyButton),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        contact.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleMedium?.copyWith(fontSize: 17),
                      ),
                    ),
                    if (contact.isPrimary) ...[
                      const SizedBox(width: AppSizes.sm),
                      const StatusBadge(
                        text: 'أساسي',
                        background: AppColors.primary,
                        color: Colors.white,
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: AppSizes.xs / 2),
                Text.rich(
                  TextSpan(
                    text: '${contact.relation} · ',
                    children: [
                      TextSpan(
                        text: contact.phone,
                        style: const TextStyle(
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                  style: textTheme.bodyMedium?.copyWith(fontSize: 14),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSizes.sm),
          TintedIconButton(
            icon: LucideIcons.phone,
            tooltip: 'اتصال',
            onPressed: onCall,
          ),
          const SizedBox(width: AppSizes.sm),
          TintedIconButton(
            icon: LucideIcons.pencil,
            tooltip: 'تعديل',
            onPressed: onEdit,
            background: AppColors.disabledFill,
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }
}
