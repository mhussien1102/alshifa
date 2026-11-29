import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../domain/entities/app_notifications.dart';


class _LeadingStyle {
  final Color background;
  final IconData icon;
  final Color iconColor;
  final Color badgeColor;
  final IconData badgeIcon;
  final Color badgeIconColor;

  const _LeadingStyle({
    required this.background,
    required this.icon,
    required this.iconColor,
    required this.badgeColor,
    required this.badgeIcon,
    this.badgeIconColor = Colors.white,
  });
}

class NotificationLeading extends StatelessWidget {
  final NotificationType type;

  const NotificationLeading({super.key, required this.type});

  static const _styles = <NotificationType, _LeadingStyle>{
    NotificationType.medicine: _LeadingStyle(
      background: AppColors.warningBg,
      icon: LucideIcons.pill,
      iconColor: Color(0xFFC98A10),
      badgeColor: AppColors.error,
      badgeIcon: LucideIcons.plus,
    ),
    NotificationType.lab: _LeadingStyle(
      background: AppColors.primaryTint,
      icon: LucideIcons.user,
      iconColor: AppColors.primaryDark,
      badgeColor: AppColors.primary,
      badgeIcon: LucideIcons.flaskConical,
    ),
    NotificationType.appointment: _LeadingStyle(
      background: AppColors.primaryTint,
      icon: LucideIcons.user,
      iconColor: AppColors.primaryDark,
      badgeColor: AppColors.success,
      badgeIcon: LucideIcons.check,
    ),
    NotificationType.message: _LeadingStyle(
      background: AppColors.primaryTint,
      icon: LucideIcons.user,
      iconColor: AppColors.primaryDark,
      badgeColor: AppColors.info,
      badgeIcon: LucideIcons.messageSquare,
    ),
    NotificationType.reminder: _LeadingStyle(
      background: AppColors.primaryTint,
      icon: LucideIcons.user,
      iconColor: AppColors.primaryDark,
      badgeColor: AppColors.accent,
      badgeIcon: LucideIcons.clock,
      badgeIconColor: AppColors.warningText,
    ),
  };

  @override
  Widget build(BuildContext context) {
    final style = _styles[type]!;

    return SizedBox(
      width: 52,
      height: 52,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: style.background,
              shape: BoxShape.circle,
            ),
            child: Icon(style.icon, size: 24, color: style.iconColor),
          ),
          Positioned(
            left: -3,
            bottom: -3,
            child: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: style.badgeColor,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: Icon(
                style.badgeIcon,
                size: 13,
                color: style.badgeIconColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}