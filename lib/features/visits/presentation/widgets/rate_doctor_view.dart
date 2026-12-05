import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/bottom_action_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/initial_avatar.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../../../doctors/domain/entities/doctor.dart';
import '../utils/visit_actions.dart';
import 'star_rating.dart';

const _ratingLabels = ['', 'وحشة', 'مش كويسة', 'مقبولة', 'كويسة جدًا', 'ممتازة'];

const _ratingTags = [
  'شرح واضح',
  'الالتزام بالموعد',
  'اهتمام بالتفاصيل',
  'نظافة العيادة',
  'وقت انتظار قليل',
];

class RateDoctorView extends StatefulWidget {
  final Doctor doctor;

  const RateDoctorView({super.key, required this.doctor});

  @override
  State<RateDoctorView> createState() => _RateDoctorViewState();
}

class _RateDoctorViewState extends State<RateDoctorView> {
  final _notesController = TextEditingController();
  final _tags = <String>{};
  int _stars = 0;
  bool _anonymous = false;

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _toggleTag(String tag) =>
      setState(() => _tags.contains(tag) ? _tags.remove(tag) : _tags.add(tag));

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final doctor = widget.doctor;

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
              const SubPageHeader(title: 'قيّم زيارتك'),
              const SizedBox(height: AppSizes.lg),
              Center(child: InitialAvatar(name: doctor.name, size: 80)),
              const SizedBox(height: AppSizes.sm),
              Text(
                doctor.name,
                textAlign: TextAlign.center,
                style: textTheme.titleMedium?.copyWith(fontSize: 19),
              ),
              Text(
                doctor.specialty,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSizes.lg),
              AppCard(
                child: Column(
                  children: [
                    Text(
                      'إيه رأيك في الزيارة؟',
                      style: textTheme.labelLarge?.copyWith(fontSize: 16),
                    ),
                    const SizedBox(height: AppSizes.sm),
                    StarRating(
                      value: _stars,
                      onChanged: (value) => setState(() => _stars = value),
                    ),
                    SizedBox(
                      height: 24,
                      child: Text(
                        _ratingLabels[_stars],
                        style: textTheme.titleMedium?.copyWith(
                          fontSize: 15,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSizes.xl),
              const SectionTitle('إيه اللي عجبك؟'),
              const SizedBox(height: AppSizes.md),
              Wrap(
                spacing: AppSizes.sm,
                runSpacing: AppSizes.sm,
                children: [
                  for (final tag in _ratingTags)
                    AppChip(
                      label: tag,
                      selected: _tags.contains(tag),
                      onTap: () => _toggleTag(tag),
                    ),
                ],
              ),
              const SizedBox(height: AppSizes.xl),
              const SectionTitle('ملاحظات إضافية'),
              const SizedBox(height: AppSizes.md),
              TextField(
                controller: _notesController,
                minLines: 3,
                maxLines: 5,
                decoration: const InputDecoration(
                  hintText: 'اكتب تجربتك (اختياري)',
                ),
              ),
              const SizedBox(height: AppSizes.sm),
              CheckboxListTile(
                value: _anonymous,
                onChanged: (value) => setState(() => _anonymous = value ?? false),
                title: Text(
                  'انشر التقييم من غير اسمي',
                  style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w500),
                ),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                activeColor: AppColors.primary,
              ),
            ],
          ),
        ),
        BottomActionBar(
          child: CustomButton(
            text: 'إرسال التقييم',
            onPressed: _stars == 0 ? null : () => submitRating(context, _stars),
          ),
        ),
      ],
    );
  }
}
