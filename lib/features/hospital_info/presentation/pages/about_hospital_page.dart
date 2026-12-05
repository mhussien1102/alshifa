import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../core/widgets/map_placeholder.dart';
import '../../../../core/widgets/section_title.dart';
import '../utils/hospital_info_actions.dart';
import '../widgets/department_tile.dart';
import '../widgets/hospital_hero.dart';
import '../widgets/hospital_info_row.dart';

const _departments = <(IconData, String)>[
  (LucideIcons.stethoscope, 'الباطنة'),
  (LucideIcons.heart, 'القلب'),
  (LucideIcons.baby, 'الأطفال'),
  (LucideIcons.bone, 'العظام'),
  (LucideIcons.scanLine, 'الأشعة'),
  (LucideIcons.flaskConical, 'المعمل'),
];

class AboutHospitalPage extends StatelessWidget {
  const AboutHospitalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          const HospitalHero(),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.screenPadding,
              AppSizes.xl,
              AppSizes.screenPadding,
              AppSizes.xxl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // TODO: بيانات المستشفى الحقيقية.
                const GroupedCard(
                  children: [
                    HospitalInfoRow(
                      icon: LucideIcons.mapPin,
                      label: 'العنوان',
                      value: '[عنوان المستشفى]',
                    ),
                    HospitalInfoRow(
                      icon: LucideIcons.clock,
                      label: 'مواعيد العيادات',
                      value: '[مواعيد العمل]',
                    ),
                    HospitalInfoRow(
                      icon: LucideIcons.phone,
                      label: 'الاستقبال',
                      value: '[رقم الاستقبال]',
                    ),
                  ],
                ),
                const SizedBox(height: AppSizes.md),
                MapPlaceholder(
                  height: 120,
                  child: Center(
                    child: ElevatedButton.icon(
                      onPressed: () => openHospitalDirections(context),
                      icon: const Icon(LucideIcons.map, size: 18),
                      label: const Text('الاتجاهات'),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 40),
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSizes.lg,
                        ),
                        shape: const StadiumBorder(),
                        textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSizes.xl),
                const SectionTitle('الأقسام'),
                const SizedBox(height: AppSizes.md),
                GridView.count(
                  crossAxisCount: 3,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: AppSizes.sm + 2,
                  crossAxisSpacing: AppSizes.sm + 2,
                  childAspectRatio: 1.05,
                  children: [
                    for (final (icon, name) in _departments)
                      DepartmentTile(
                        icon: icon,
                        name: name,
                        onTap: () => openDepartment(context),
                      ),
                  ],
                ),
                const SizedBox(height: AppSizes.md),
                Text(
                  'دوس على أي قسم عشان تشوف أطباءه',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
