import 'package:flutter/material.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/sheet_header.dart';
import '../../domain/entities/vital_reading.dart';

class NewReading {
  final String display;
  final double value;

  const NewReading({required this.display, required this.value});
}

class AddReadingSheet extends StatefulWidget {
  final VitalType type;

  const AddReadingSheet({super.key, required this.type});

  @override
  State<AddReadingSheet> createState() => _AddReadingSheetState();
}

class _AddReadingSheetState extends State<AddReadingSheet> {
  final _formKey = GlobalKey<FormState>();
  final _mainController = TextEditingController();
  final _secondController = TextEditingController();

  bool get _isPressure => widget.type == VitalType.pressure;

  @override
  void dispose() {
    _mainController.dispose();
    _secondController.dispose();
    super.dispose();
  }

  String? _number(String? value) {
    final parsed = double.tryParse((value ?? '').trim());
    if (parsed == null || parsed <= 0) return 'اكتب رقم صحيح';
    return null;
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final main = double.parse(_mainController.text.trim());
    final display = _isPressure
        ? '${main.toInt()}/${double.parse(_secondController.text.trim()).toInt()}'
        : _mainController.text.trim();
    Navigator.of(context).pop(NewReading(display: display, value: main));
  }

  @override
  Widget build(BuildContext context) {
    const numberType = TextInputType.numberWithOptions(decimal: true);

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
                title: 'قراءة ${widget.type.label}',
                onClose: () => Navigator.of(context).pop(),
              ),
              const SizedBox(height: AppSizes.lg),
              if (_isPressure)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: CustomTextField(
                        label: 'الانقباضي (العالي)',
                        hint: '120',
                        controller: _mainController,
                        compact: true,
                        keyboardType: numberType,
                        textDirection: TextDirection.ltr,
                        validator: _number,
                      ),
                    ),
                    const SizedBox(width: AppSizes.md),
                    Expanded(
                      child: CustomTextField(
                        label: 'الانبساطي (الواطي)',
                        hint: '80',
                        controller: _secondController,
                        compact: true,
                        keyboardType: numberType,
                        textDirection: TextDirection.ltr,
                        textInputAction: TextInputAction.done,
                        validator: _number,
                      ),
                    ),
                  ],
                )
              else
                CustomTextField(
                  label: 'القراءة (${widget.type.unit})',
                  hint: '0',
                  controller: _mainController,
                  compact: true,
                  keyboardType: numberType,
                  textDirection: TextDirection.ltr,
                  textInputAction: TextInputAction.done,
                  validator: _number,
                ),
              const SizedBox(height: AppSizes.xxl),
              CustomButton(text: 'حفظ القراءة', onPressed: _save),
            ],
          ),
        ),
      ),
    );
  }
}
