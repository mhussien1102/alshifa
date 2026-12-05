import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/utils/ui_message.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/bottom_action_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/info_banner.dart';
import '../../../../core/widgets/initial_avatar.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../../domain/entities/medical_record.dart';
import '../../domain/entities/radiology_report.dart';
import '../utils/lab_result_actions.dart';
import '../utils/medical_records_actions.dart';
import 'lab_summary_card.dart';

class RadiologyDetailsView extends StatelessWidget {
  final MedicalRecord record;
  final RadiologyReport? report;

  const RadiologyDetailsView({super.key, required this.record, this.report});

  @override
  Widget build(BuildContext context) {
    final report = this.report;

    return Column(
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
              const SubPageHeader(title: 'تفاصيل الأشعة'),
              const SizedBox(height: AppSizes.lg),
              _ImagePreview(imagesCount: report?.imagesCount ?? 0),
              const SizedBox(height: AppSizes.md + 2),
              LabSummaryCard(record: record, doctorName: 'قسم الأشعة'),
              const SizedBox(height: AppSizes.lg),
              const SectionTitle('تقرير الأخصائي'),
              const SizedBox(height: AppSizes.sm + 2),
              if (report == null)
                const InfoBanner(
                  icon: LucideIcons.info,
                  text: 'التقرير المكتوب لسه مش متاح في التطبيق، حمّل الملف.',
                )
              else
                _ReportCard(report: report),
            ],
          ),
        ),
        BottomActionBar(
          child: Row(
            children: [
              Expanded(
                child: CustomButton(
                  text: 'تحميل التقرير',
                  type: CustomButtonType.outlined,
                  onPressed: () => downloadRecord(context, record),
                ),
              ),
              const SizedBox(width: AppSizes.sm),
              Expanded(
                child: CustomButton(
                  text: 'مشاركة مع طبيب',
                  onPressed: () => shareRecordWithDoctor(context, record),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ImagePreview extends StatelessWidget {
  final int imagesCount;

  const _ImagePreview({required this.imagesCount});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final faded = Colors.white.withValues(alpha: 0.75);

    return Container(
      height: 196,
      decoration: BoxDecoration(
        color: AppColors.textPrimary,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
      ),
      child: Stack(
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(LucideIcons.scanLine, size: 44, color: faded),
                const SizedBox(height: AppSizes.sm),
                Text('صورة الأشعة', style: textTheme.bodySmall?.copyWith(color: faded)),
              ],
            ),
          ),
          if (imagesCount > 0)
            PositionedDirectional(
              start: AppSizes.md,
              bottom: AppSizes.md,
              child: Material(
                color: Colors.white.withValues(alpha: 0.92),
                shape: const StadiumBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  // TODO: افتح معرض صور الأشعة لما الصور تيجي من الـ API.
                  onTap: () => showAppMessage(context, 'عرض الصور محتاج ربط بالـ API'),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.md + 2,
                      vertical: AppSizes.sm,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(LucideIcons.image, size: 16, color: AppColors.primaryDark),
                        const SizedBox(width: 6),
                        Text(
                          'عرض الصور (${Formatters.digits(imagesCount)})',
                          style: textTheme.labelLarge?.copyWith(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  final RadiologyReport report;

  const _ReportCard({required this.report});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              InitialAvatar(name: report.radiologistName, size: 36),
              const SizedBox(width: AppSizes.sm + 2),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(report.radiologistName, style: textTheme.labelLarge?.copyWith(fontSize: 15)),
                  Text('أخصائي الأشعة', style: textTheme.bodySmall),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSizes.md),
          Text(
            'الملاحظات',
            style: textTheme.labelLarge?.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSizes.xs),
          Text(
            report.findings,
            style: textTheme.bodyLarge?.copyWith(fontSize: 15, height: 1.7),
          ),
          const SizedBox(height: AppSizes.md),
          InfoBanner(
            icon: LucideIcons.clipboardCheck,
            title: 'الخلاصة',
            text: report.impression,
          ),
        ],
      ),
    );
  }
}
