import 'package:flutter/material.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/sheet_header.dart';
import '../../data/datasources/family_sample_data.dart';

class NewFamilyMember {
  final String name;
  final String relation;

  const NewFamilyMember({required this.name, required this.relation});
}

class AddMemberSheet extends StatefulWidget {
  const AddMemberSheet({super.key});

  @override
  State<AddMemberSheet> createState() => _AddMemberSheetState();
}

class _AddMemberSheetState extends State<AddMemberSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  String _relation = familyRelations.first;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pop(
      NewFamilyMember(name: _nameController.text.trim(), relation: _relation),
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
                title: 'إضافة فرد',
                onClose: () => Navigator.of(context).pop(),
              ),
              const SizedBox(height: AppSizes.lg),
              CustomTextField(
                label: 'الاسم بالكامل',
                hint: 'زي ما في البطاقة أو شهادة الميلاد',
                controller: _nameController,
                compact: true,
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.done,
                validator: (value) => Validators.required(value, 'الاسم'),
              ),
              const SizedBox(height: AppSizes.md),
              Text('صلة القرابة', style: textTheme.labelLarge),
              const SizedBox(height: AppSizes.sm),
              Wrap(
                spacing: AppSizes.sm,
                runSpacing: AppSizes.sm,
                children: [
                  for (final relation in familyRelations)
                    ChoiceChip(
                      label: Text(relation),
                      selected: relation == _relation,
                      showCheckmark: false,
                      labelStyle: textTheme.labelLarge?.copyWith(
                        color: relation == _relation ? Colors.white : null,
                      ),
                      onSelected: (_) => setState(() => _relation = relation),
                    ),
                ],
              ),
              const SizedBox(height: AppSizes.xxl),
              CustomButton(text: 'إضافة', onPressed: _save),
            ],
          ),
        ),
      ),
    );
  }
}
