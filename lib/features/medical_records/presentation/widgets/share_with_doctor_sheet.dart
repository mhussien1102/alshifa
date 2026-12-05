import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/initial_avatar.dart';
import '../../../../core/widgets/sheet_header.dart';
import '../../../doctors/data/datasources/doctors_sample_data.dart';
import '../../../doctors/domain/entities/doctor.dart';
import '../../domain/entities/medical_record.dart';

class ShareWithDoctorSheet extends StatefulWidget {
  final MedicalRecord record;

  const ShareWithDoctorSheet({super.key, required this.record});

  @override
  State<ShareWithDoctorSheet> createState() => _ShareWithDoctorSheetState();
}

class _ShareWithDoctorSheetState extends State<ShareWithDoctorSheet> {
  final _noteController = TextEditingController();
  String _query = '';
  Doctor? _selected = sampleDoctors.first;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final doctors = sampleDoctors
        .where((d) => _query.isEmpty || d.name.contains(_query) || d.specialty.contains(_query))
        .toList();
    final selected = _selected;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSizes.screenPadding,
          AppSizes.lg,
          AppSizes.screenPadding,
          AppSizes.xxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SheetHeader(
              title: 'مشاركة النتيجة',
              onClose: () => Navigator.of(context).pop(),
            ),
            const SizedBox(height: AppSizes.md + 2),
            Container(
              padding: const EdgeInsets.all(AppSizes.md),
              decoration: BoxDecoration(
                color: AppColors.primaryTintLight,
                borderRadius: BorderRadius.circular(AppSizes.radiusField + 2),
                border: Border.all(color: AppColors.primaryTintBorder),
              ),
              child: Row(
                children: [
                  Container(
                    width: AppSizes.circleButton,
                    height: AppSizes.circleButton,
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      borderRadius: BorderRadius.circular(AppSizes.md),
                    ),
                    child: const Icon(LucideIcons.fileText, size: 22, color: Colors.white),
                  ),
                  const SizedBox(width: AppSizes.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.record.title, style: textTheme.titleMedium?.copyWith(fontSize: 15)),
                        Text(
                          Formatters.date(widget.record.date),
                          style: textTheme.bodySmall?.copyWith(fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSizes.md + 2),
            AppSearchBar(
              hint: 'ابحث عن طبيب',
              onChanged: (value) => setState(() => _query = value.trim()),
            ),
            const SizedBox(height: AppSizes.md + 2),
            Text('أطبائك', style: textTheme.labelLarge?.copyWith(color: AppColors.textSecondary)),
            const SizedBox(height: AppSizes.sm),
            for (final doctor in doctors) ...[
              _DoctorOption(
                doctor: doctor,
                selected: doctor == selected,
                onTap: () => setState(() => _selected = doctor),
              ),
              const SizedBox(height: AppSizes.sm),
            ],
            const SizedBox(height: AppSizes.sm),
            Text.rich(
              TextSpan(
                text: 'رسالة للطبيب ',
                children: [
                  TextSpan(
                    text: '(اختياري)',
                    style: textTheme.bodyMedium?.copyWith(fontSize: 14),
                  ),
                ],
              ),
              style: textTheme.labelLarge,
            ),
            const SizedBox(height: AppSizes.sm),
            TextField(
              controller: _noteController,
              maxLines: 2,
              decoration: const InputDecoration(
                hintText: 'اكتب سؤالك أو ملاحظتك للطبيب',
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            CustomButton(
              text: selected == null ? 'اختر طبيب' : 'مشاركة مع ${selected.name}',
              onPressed: selected == null
                  ? null
                  : () => Navigator.of(context).pop(selected),
            ),
          ],
        ),
      ),
    );
  }
}

class _DoctorOption extends StatelessWidget {
  final Doctor doctor;
  final bool selected;
  final VoidCallback onTap;

  const _DoctorOption({
    required this.doctor,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: selected ? AppColors.primaryTintLight : AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusField + 2),
        side: BorderSide(
          color: selected ? AppColors.primary : AppColors.border,
          width: selected ? 1.5 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.md),
          child: Row(
            children: [
              InitialAvatar(name: doctor.name, size: AppSizes.circleButton),
              const SizedBox(width: AppSizes.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(doctor.name, style: textTheme.titleMedium),
                    Text(doctor.specialty, style: textTheme.bodySmall?.copyWith(fontSize: 13)),
                  ],
                ),
              ),
              Icon(
                selected ? Icons.radio_button_checked : Icons.radio_button_off,
                color: selected ? AppColors.primary : AppColors.border,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
