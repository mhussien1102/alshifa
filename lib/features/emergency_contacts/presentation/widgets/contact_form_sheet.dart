import 'package:flutter/material.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/sheet_header.dart';
import '../../data/datasources/emergency_contacts_sample_data.dart';
import '../../domain/entities/emergency_contact.dart';

sealed class ContactFormResult {
  const ContactFormResult();
}

class ContactSaved extends ContactFormResult {
  final EmergencyContact contact;
  const ContactSaved(this.contact);
}

class ContactDeleted extends ContactFormResult {
  final String id;
  const ContactDeleted(this.id);
}

class ContactFormSheet extends StatefulWidget {
  final EmergencyContact? contact;

  const ContactFormSheet({super.key, this.contact});

  @override
  State<ContactFormSheet> createState() => _ContactFormSheetState();
}

class _ContactFormSheetState extends State<ContactFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _nameController =
      TextEditingController(text: widget.contact?.name);
  late final _phoneController =
      TextEditingController(text: widget.contact?.phone);
  late String _relation = widget.contact?.relation ?? contactRelations.first;

  bool get _isEditing => widget.contact != null;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final base = widget.contact ??
        EmergencyContact(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          name: '',
          relation: '',
          phone: '',
        );
    Navigator.of(context).pop(
      ContactSaved(
        base.copyWith(
          name: _nameController.text.trim(),
          relation: _relation,
          phone: _phoneController.text.replaceAll(' ', ''),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.authPadding),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SheetHeader(
                title: _isEditing ? 'تعديل جهة الاتصال' : 'إضافة جهة اتصال',
                onClose: () => Navigator.of(context).pop(),
              ),
              const SizedBox(height: AppSizes.lg),
              CustomTextField(
                label: 'الاسم',
                hint: 'اسم الشخص',
                controller: _nameController,
                compact: true,
                keyboardType: TextInputType.name,
                validator: (value) => Validators.required(value, 'الاسم'),
              ),
              const SizedBox(height: AppSizes.md),
              CustomTextField(
                label: 'رقم الموبايل',
                hint: '01xxxxxxxxx',
                controller: _phoneController,
                compact: true,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.done,
                validator: Validators.phone,
              ),
              const SizedBox(height: AppSizes.md),
              Text('صلة القرابة', style: textTheme.labelLarge),
              const SizedBox(height: AppSizes.sm),
              Wrap(
                spacing: AppSizes.sm,
                runSpacing: AppSizes.sm,
                children: [
                  for (final relation in contactRelations)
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
              CustomButton(text: 'حفظ', onPressed: _save),
              if (_isEditing) ...[
                const SizedBox(height: AppSizes.sm),
                CustomButton(
                  text: 'حذف جهة الاتصال',
                  type: CustomButtonType.danger,
                  height: AppSizes.secondaryButtonHeight,
                  onPressed: () => Navigator.of(context)
                      .pop(ContactDeleted(widget.contact!.id)),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
