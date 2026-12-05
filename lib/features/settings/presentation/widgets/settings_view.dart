import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_switch.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../cubit/settings_cubit.dart';
import '../utils/settings_actions.dart';
import 'settings_section.dart';
import 'settings_tile.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SettingsCubit>();

    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.screenPadding,
            AppSizes.xxl,
            AppSizes.screenPadding,
            AppSizes.xxl,
          ),
          children: [
            const SubPageHeader(title: 'الإعدادات'),
            const SizedBox(height: AppSizes.xl),
            SettingsSection(
              title: 'الحساب',
              children: [
                SettingsTile(
                  icon: LucideIcons.lock,
                  label: 'تغيير كلمة السر',
                  onTap: () => openChangePassword(context),
                ),
                SettingsTile(
                  icon: LucideIcons.globe,
                  label: 'اللغة',
                  value: 'العربية',
                  onTap: () => showLanguageInfo(context),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.lg),
            SettingsSection(
              title: 'الإشعارات',
              children: [
                SettingsTile(
                  icon: LucideIcons.bell,
                  label: 'تذكير المواعيد',
                  trailing: AppSwitch(
                    value: state.appointmentReminders,
                    onChanged: cubit.setAppointmentReminders,
                  ),
                ),
                SettingsTile(
                  icon: LucideIcons.flaskConical,
                  label: 'نتايج التحاليل',
                  trailing: AppSwitch(
                    value: state.labResults,
                    onChanged: cubit.setLabResults,
                  ),
                ),
                SettingsTile(
                  icon: LucideIcons.megaphone,
                  label: 'العروض والأخبار',
                  trailing: AppSwitch(
                    value: state.offers,
                    onChanged: cubit.setOffers,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.lg),
            SettingsSection(
              title: 'المظهر',
              children: [
                SettingsTile(
                  icon: LucideIcons.moon,
                  label: 'الوضع الليلي',
                  // TODO: اربطه بـ ThemeMode لما يكون في ثيم داكن.
                  trailing: AppSwitch(
                    value: state.darkMode,
                    onChanged: cubit.setDarkMode,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.lg),
            SettingsSection(
              title: 'عن التطبيق',
              children: [
                SettingsTile(
                  icon: LucideIcons.shieldCheck,
                  label: 'الخصوصية والأمان',
                  onTap: () => openPrivacy(context),
                ),
                SettingsTile(
                  icon: LucideIcons.fileText,
                  label: 'الشروط والأحكام',
                  onTap: () => openTerms(context),
                ),
                const SettingsTile(
                  icon: LucideIcons.info,
                  label: 'إصدار التطبيق',
                  value: '١٫٠٫٠',
                ),
              ],
            ),
            const SizedBox(height: AppSizes.lg),
            _DeleteAccountTile(onTap: () => deleteAccount(context)),
          ],
        );
      },
    );
  }
}

class _DeleteAccountTile extends StatelessWidget {
  final VoidCallback onTap;

  const _DeleteAccountTile({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        side: const BorderSide(color: AppColors.border),
      ),
      child: SettingsTile(
        icon: LucideIcons.trash2,
        label: 'حذف الحساب',
        color: AppColors.error,
        onTap: onTap,
      ),
    );
  }
}
