import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../app/shell/shell_actions.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../utils/profile_actions.dart';
import 'profile_menu_item.dart';

class ProfileMenu extends StatelessWidget {
  const ProfileMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final sections = <(String, List<ProfileMenuItem>)>[
      (
        'حسابي',
        [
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
            icon: LucideIcons.receipt,
            label: 'الفواتير',
            onTap: () => openRoute(context, AppRoutes.invoices),
          ),
          ProfileMenuItem(
            icon: LucideIcons.creditCard,
            label: 'طرق الدفع',
            onTap: () => openRoute(context, AppRoutes.paymentMethods),
          ),
          ProfileMenuItem(
            icon: LucideIcons.mapPin,
            label: 'عناويني',
            onTap: () => openRoute(context, AppRoutes.addresses),
          ),
        ],
      ),
      (
        'صحتي وعيلتي',
        [
          ProfileMenuItem(
            icon: LucideIcons.heart,
            label: 'الأطباء المفضلين',
            onTap: () => openRoute(context, AppRoutes.favoriteDoctors),
          ),
          ProfileMenuItem(
            icon: LucideIcons.pill,
            label: 'تذكير الأدوية',
            onTap: () => openRoute(context, AppRoutes.medReminders),
          ),
          ProfileMenuItem(
            icon: LucideIcons.activity,
            label: 'القياسات الحيوية',
            onTap: () => openRoute(context, AppRoutes.vitals),
          ),
          ProfileMenuItem(
            icon: LucideIcons.users,
            label: 'أفراد العيلة',
            onTap: () => openRoute(context, AppRoutes.familyMembers),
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
        ],
      ),
      (
        'التطبيق',
        [
          ProfileMenuItem(
            icon: LucideIcons.bell,
            label: 'الإشعارات',
            onTap: () => openNotifications(context),
          ),
          ProfileMenuItem(
            icon: LucideIcons.settings,
            label: 'الإعدادات',
            onTap: () => openRoute(context, AppRoutes.settings),
          ),
          ProfileMenuItem(
            icon: LucideIcons.building2,
            label: 'عن المستشفى',
            onTap: () => openRoute(context, AppRoutes.aboutHospital),
          ),
        ],
      ),
    ];

    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (title, items) in sections) ...[
          if (title != sections.first.$1) const SizedBox(height: AppSizes.lg),
          Padding(
            padding: const EdgeInsets.only(
              right: AppSizes.xs,
              bottom: AppSizes.sm,
            ),
            child: Text(
              title,
              style: textTheme.labelLarge?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Material(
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
          ),
        ],
      ],
    );
  }
}
