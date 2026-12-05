import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/widgets/bottom_action_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/info_banner.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../../domain/entities/medical_record.dart';
import '../../domain/entities/prescription.dart';
import '../utils/prescription_actions.dart';
import 'medicine_card.dart';
import 'prescription_header_card.dart';

class PrescriptionDetailsView extends StatefulWidget {
  final MedicalRecord record;
  final Prescription? prescription;

  const PrescriptionDetailsView({
    super.key,
    required this.record,
    this.prescription,
  });

  @override
  State<PrescriptionDetailsView> createState() =>
      _PrescriptionDetailsViewState();
}

class _PrescriptionDetailsViewState extends State<PrescriptionDetailsView> {
  bool _reminderOn = false;

  @override
  Widget build(BuildContext context) {
    final prescription = widget.prescription;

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
              const SubPageHeader(title: 'تفاصيل الوصفة'),
              const SizedBox(height: AppSizes.lg),
              PrescriptionHeaderCard(
                record: widget.record,
                prescription: prescription,
              ),
              const SizedBox(height: AppSizes.lg + 2),
              if (prescription == null)
                const InfoBanner(
                  icon: LucideIcons.info,
                  text: 'تفاصيل الأدوية لسه مش متاحة في التطبيق.',
                )
              else ...[
                SectionTitle(
                  'الأدوية (${Formatters.digits(prescription.medicines.length)})',
                ),
                const SizedBox(height: AppSizes.sm + 2),
                for (final medicine in prescription.medicines) ...[
                  MedicineCard(medicine: medicine),
                  const SizedBox(height: AppSizes.md),
                ],
                if (prescription.instructions != null)
                  InfoBanner(
                    icon: LucideIcons.fileText,
                    tone: InfoBannerTone.warning,
                    title: 'تعليمات الطبيب',
                    text: prescription.instructions!,
                  ),
              ],
            ],
          ),
        ),
        if (prescription != null)
          BottomActionBar(
            child: Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: _reminderOn ? 'إيقاف التذكير' : 'فعّل التذكير',
                    type: CustomButtonType.outlined,
                    onPressed: () {
                      setState(() => _reminderOn = !_reminderOn);
                      toggleMedicineReminder(context, enabled: _reminderOn);
                    },
                  ),
                ),
                const SizedBox(width: AppSizes.sm),
                Expanded(
                  child: CustomButton(
                    text: 'اطلب الأدوية',
                    onPressed: () => orderPrescription(context),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
