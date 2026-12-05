import 'package:flutter/material.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/sheet_header.dart';
import '../../domain/entities/address.dart';

sealed class AddressFormResult {
  const AddressFormResult();
}

class AddressSaved extends AddressFormResult {
  final Address address;
  const AddressSaved(this.address);
}

class AddressDeleted extends AddressFormResult {
  final String id;
  const AddressDeleted(this.id);
}

class AddressFormSheet extends StatefulWidget {
  final Address? address;

  const AddressFormSheet({super.key, this.address});

  @override
  State<AddressFormSheet> createState() => _AddressFormSheetState();
}

class _AddressFormSheetState extends State<AddressFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _detailsController =
      TextEditingController(text: widget.address?.details);
  late final _phoneController =
      TextEditingController(text: widget.address?.phone);
  late AddressType _type = widget.address?.type ?? AddressType.home;

  bool get _isEditing => widget.address != null;

  @override
  void dispose() {
    _detailsController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final base = widget.address ??
        Address(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          type: _type,
          details: '',
          phone: '',
        );
    Navigator.of(context).pop(
      AddressSaved(
        base.copyWith(
          type: _type,
          details: _detailsController.text.trim(),
          phone: _phoneController.text.replaceAll(' ', ''),
        ),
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
                title: _isEditing ? 'تعديل العنوان' : 'عنوان جديد',
                onClose: () => Navigator.of(context).pop(),
              ),
              const SizedBox(height: AppSizes.lg),
              Text('نوع العنوان', style: textTheme.labelLarge),
              const SizedBox(height: AppSizes.sm),
              Wrap(
                spacing: AppSizes.sm,
                children: [
                  for (final type in AddressType.values)
                    ChoiceChip(
                      avatar: Icon(
                        type.icon,
                        size: 18,
                        color: type == _type ? Colors.white : null,
                      ),
                      label: Text(type.label),
                      selected: type == _type,
                      showCheckmark: false,
                      labelStyle: textTheme.labelLarge?.copyWith(
                        color: type == _type ? Colors.white : null,
                      ),
                      onSelected: (_) => setState(() => _type = type),
                    ),
                ],
              ),
              const SizedBox(height: AppSizes.md),
              CustomTextField(
                label: 'العنوان بالتفصيل',
                hint: 'الشارع، رقم العمارة، الدور، المنطقة',
                controller: _detailsController,
                maxLines: 2,
                keyboardType: TextInputType.streetAddress,
                validator: (value) => Validators.required(value, 'العنوان'),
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
              const SizedBox(height: AppSizes.xxl),
              CustomButton(text: 'حفظ العنوان', onPressed: _save),
              if (_isEditing) ...[
                const SizedBox(height: AppSizes.sm),
                CustomButton(
                  text: 'حذف العنوان',
                  type: CustomButtonType.danger,
                  height: AppSizes.secondaryButtonHeight,
                  onPressed: () => Navigator.of(context)
                      .pop(AddressDeleted(widget.address!.id)),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
