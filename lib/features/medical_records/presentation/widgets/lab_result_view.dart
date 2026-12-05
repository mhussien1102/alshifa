import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/bottom_action_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/info_banner.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../../domain/entities/lab_test_result.dart';
import '../../domain/entities/medical_record.dart';
import '../utils/lab_result_actions.dart';
import '../utils/medical_records_actions.dart';
import 'lab_results_table.dart';
import 'lab_summary_card.dart';
import 'lab_summary_chips.dart';

class LabResultView extends StatelessWidget {
  final MedicalRecord record;
  final LabReport? report;

  const LabResultView({super.key, required this.record, required this.report});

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
              const SubPageHeader(title: 'نتيجة التحليل'),
              const SizedBox(height: AppSizes.lg),
              LabSummaryCard(record: record, doctorName: report?.doctorName),
              const SizedBox(height: AppSizes.md + 2),
              if (report == null)
                const InfoBanner(
                  icon: LucideIcons.info,
                  text: 'النتيجة التفصيلية للتحليل ده مش متاحة في التطبيق لسه، حمّل ملف الـ PDF.',
                )
              else ...[
                LabSummaryChips(report: report),
                const SizedBox(height: AppSizes.md + 2),
                LabResultsTable(results: report.results),
                if (report.doctorNote != null) ...[
                  const SizedBox(height: AppSizes.md + 2),
                  InfoBanner(
                    icon: LucideIcons.stethoscope,
                    title: 'ملاحظة الطبيب',
                    text: report.doctorNote!,
                  ),
                ],
              ],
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
