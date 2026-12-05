import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/bottom_action_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/initial_avatar.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../../../appointments/domain/entities/appointment.dart';
import '../utils/visit_actions.dart';
import '../widgets/follow_up_card.dart';
import '../widgets/visit_section_card.dart';

class VisitSummaryPage extends StatelessWidget {
  final Appointment appointment;

  const VisitSummaryPage({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final doctor = appointment.doctor;
    final placeholder = textTheme.bodyMedium;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSizes.screenPadding,
                  AppSizes.xxl,
                  AppSizes.screenPadding,
                  AppSizes.xl,
                ),
                children: [
                  const SubPageHeader(title: 'ملخص الزيارة'),
                  const SizedBox(height: AppSizes.lg),
                  AppCard(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            InitialAvatar(
                              name: doctor.name,
                              size: AppSizes.emergencyButton,
                            ),
                            const SizedBox(width: AppSizes.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    doctor.name,
                                    style: textTheme.titleMedium
                                        ?.copyWith(fontSize: 17),
                                  ),
                                  Text(doctor.specialty, style: placeholder),
                                ],
                              ),
                            ),
                            const StatusBadge(
                              text: 'تمت',
                              background: Color(0xFFE3F3EA),
                              color: Color(0xFF1E6B42),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSizes.md),
                        Row(
                          children: [
                            const Icon(
                              LucideIcons.calendar,
                              size: 16,
                              color: AppColors.textSecondary,
                            ),
                            const SizedBox(width: AppSizes.xs + 2),
                            Expanded(
                              child: Text(
                                Formatters.appointmentSummary(
                                  appointment.day,
                                  appointment.time,
                                ),
                                style: placeholder?.copyWith(fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSizes.md),
                  // TODO: البيانات دي هتيجي من تقرير الطبيب في الـ API.
                  VisitSectionCard(
                    icon: LucideIcons.stethoscope,
                    title: 'التشخيص',
                    child: Text('[التشخيص كما كتبه الطبيب]', style: placeholder),
                  ),
                  const SizedBox(height: AppSizes.md),
                  VisitSectionCard(
                    icon: LucideIcons.fileText,
                    title: 'ملاحظات الطبيب',
                    child: Text(
                      '[ملاحظات وتعليمات الطبيب للمريض]',
                      style: placeholder,
                    ),
                  ),
                  const SizedBox(height: AppSizes.md),
                  VisitSectionCard(
                    icon: LucideIcons.pill,
                    title: 'الأدوية الموصوفة',
                    child: Text('[الأدوية في الوصفة]', style: placeholder),
                  ),
                  const SizedBox(height: AppSizes.md),
                  VisitSectionCard(
                    icon: LucideIcons.flaskConical,
                    title: 'تحاليل مطلوبة',
                    child: const Wrap(
                      spacing: AppSizes.sm,
                      runSpacing: AppSizes.sm,
                      children: [
                        StatusBadge(
                          text: '[اسم التحليل]',
                          background: AppColors.disabledFill,
                          color: AppColors.textPrimary,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSizes.md),
                  FollowUpCard(onBook: () => bookFollowUp(context, doctor)),
                ],
              ),
            ),
            BottomActionBar(
              child: Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      text: 'تحميل PDF',
                      type: CustomButtonType.outlined,
                      onPressed: () => downloadVisitPdf(context),
                    ),
                  ),
                  const SizedBox(width: AppSizes.sm),
                  Expanded(
                    child: CustomButton(
                      text: 'قيّم الزيارة',
                      onPressed: () => openRateDoctor(context, doctor),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
