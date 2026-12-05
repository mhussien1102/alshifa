import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/shell/shell_actions.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../utils/profile_actions.dart';
import 'profile_menu_item.dart';

class ProfileMenu extends StatelessWidget {
  const ProfileMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ProfileMenuItem(
        icon: LucideIcons.user,
        label: 'بياناتي الشخصية',
        onTap: () => openPersonalInfo(context),
      ),
      ProfileMenuItem(
        icon: LucideIcons.calendar,
        label: 'مواعيدي',
        onTap: () => openAppointments(context),
      ),
      ProfileMenuItem(
        icon: LucideIcons.package,
        label: 'طلباتي',
        onTap: () => openMyOrders(context),
      ),
      ProfileMenuItem(
        icon: LucideIcons.shield,
        label: 'التأمين الطبي',
        onTap: () => openInsurance(context),
      ),
      ProfileMenuItem(
        icon: LucideIcons.phone,
        label: 'جهات اتصال الطوارئ',
        onTap: () => openEmergencyContacts(context),
      ),
      ProfileMenuItem(
        icon: LucideIcons.bell,
        label: 'الإشعارات',
        onTap: () => openNotifications(context),
      ),
    ];

    return Material(
      color: AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        side: const BorderSide(color: AppColors.border),
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: AppColors.border),
            items[i],
          ],
        ],
      ),
    );
  }
}
