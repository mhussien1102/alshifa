import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/sheet_header.dart';
import '../../data/datasources/med_reminders_sample_data.dart';

class NewReminder {
  final String name;
  final String time;
  final String note;

  const NewReminder({required this.name, required this.time, required this.note});
}

class AddReminderSheet extends StatefulWidget {
  const AddReminderSheet({super.key});

  @override
  State<AddReminderSheet> createState() => _AddReminderSheetState();
}

class _AddReminderSheetState extends State<AddReminderSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  TimeOfDay _time = const TimeOfDay(hour: 9, minute: 0);
  String _note = medTimingNotes[1];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  String get _timeLabel {
    final hour = _time.hourOfPeriod == 0 ? 12 : _time.hourOfPeriod;
    final minute = _time.minute.toString().padLeft(2, '0');
    final period = _time.period == DayPeriod.am ? 'ص' : 'م';
    return '${Formatters.digits(hour)}:${Formatters.digits(minute)} $period';
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _time);
    if (picked != null) setState(() => _time = picked);
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pop(
      NewReminder(
        name: _nameController.text.trim(),
        time: _timeLabel,
        note: _note,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.authPadding),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SheetHeader(
                title: 'تذكير جديد',
                onClose: () => Navigator.of(context).pop(),
              ),
              const SizedBox(height: AppSizes.lg),
              CustomTextField(
                label: 'اسم الدوا',
                hint: 'زي ما مكتوب على العلبة',
                controller: _nameController,
                compact: true,
                textInputAction: TextInputAction.done,
                validator: (value) => Validators.required(value, 'اسم الدوا'),
              ),
              const SizedBox(height: AppSizes.md),
              Text('الميعاد', style: textTheme.labelLarge),
              const SizedBox(height: AppSizes.sm),
              OutlinedButton.icon(
                onPressed: _pickTime,
                icon: const Icon(LucideIcons.clock, size: 20),
                label: Text(_timeLabel),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(AppSizes.fieldHeight),
                  foregroundColor: AppColors.textPrimary,
                  side: const BorderSide(color: AppColors.border),
                  alignment: AlignmentDirectional.centerStart,
                ),
              ),
              const SizedBox(height: AppSizes.md),
              Text('إمتى؟', style: textTheme.labelLarge),
              const SizedBox(height: AppSizes.sm),
              Wrap(
                spacing: AppSizes.sm,
                runSpacing: AppSizes.sm,
                children: [
                  for (final note in medTimingNotes)
                    ChoiceChip(
                      label: Text(note),
                      selected: note == _note,
                      showCheckmark: false,
                      labelStyle: textTheme.labelLarge?.copyWith(
                        color: note == _note ? Colors.white : null,
                      ),
                      onSelected: (_) => setState(() => _note = note),
                    ),
                ],
              ),
              const SizedBox(height: AppSizes.xxl),
              CustomButton(text: 'حفظ التذكير', onPressed: _save),
            ],
          ),
        ),
      ),
    );
  }
}
