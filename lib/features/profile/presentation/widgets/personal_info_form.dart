import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/data_helper.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/bottom_action_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../../../auth/presentation/cubit/user_cubit.dart';
import '../../../auth/presentation/utils/register_actions.dart';
import '../../../auth/presentation/widgets/birth_date_row.dart';
import '../../../auth/presentation/widgets/gender_selector.dart';
import '../../data/datasources/personal_info_sample_data.dart';
import '../utils/profile_actions.dart';
import 'blood_type_field.dart';
import 'profile_summary_card.dart';

class PersonalInfoForm extends StatefulWidget {
  const PersonalInfoForm({super.key});

  @override
  State<PersonalInfoForm> createState() => _PersonalInfoFormState();
}

class _PersonalInfoFormState extends State<PersonalInfoForm> {
  final _formKey = GlobalKey<FormState>();
  late final _nameController =
      TextEditingController(text: context.read<UserCubit>().state.name);
  final _emailController = TextEditingController(text: sampleEmail);
  final _phoneController = TextEditingController(text: samplePhone);
  final _birthDateController = TextEditingController();
  final _ageController = TextEditingController();
  DateTime? _birthDate;
  String _bloodType = sampleBloodType;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _birthDateController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _onBirthDatePicked(DateTime date) {
    setState(() {
      _birthDate = date;
      _birthDateController.text = Formatters.date(date);
      _ageController.text = Formatters.age(DateHelpers.calculateAge(date));
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserCubit>().state;

    return Form(
      key: _formKey,
      child: Column(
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
                const SubPageHeader(title: 'بياناتي الشخصية'),
                const SizedBox(height: AppSizes.lg),
                ProfileSummaryCard(user: user, compact: true),
                const SizedBox(height: AppSizes.lg),
                CustomTextField(
                  label: 'الاسم',
                  hint: 'اسمك بالكامل',
                  controller: _nameController,
                  compact: true,
                  keyboardType: TextInputType.name,
                  validator: (value) => Validators.required(value, 'الاسم'),
                ),
                const SizedBox(height: AppSizes.md),
                CustomTextField(
                  label: 'البريد الإلكتروني',
                  hint: 'name@example.com',
                  controller: _emailController,
                  compact: true,
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.email,
                ),
                const SizedBox(height: AppSizes.md),
                CustomTextField(
                  label: 'رقم الموبايل',
                  hint: '01xxxxxxxxx',
                  controller: _phoneController,
                  compact: true,
                  keyboardType: TextInputType.phone,
                  validator: Validators.phone,
                ),
                const SizedBox(height: AppSizes.md),
                GenderSelector(initialValue: sampleGender),
                const SizedBox(height: AppSizes.md),
                BirthDateRow(
                  birthDateController: _birthDateController,
                  ageController: _ageController,
                  onPickDate: () => pickBirthDate(
                    context,
                    initialDate: _birthDate,
                    onPicked: _onBirthDatePicked,
                  ),
                ),
                const SizedBox(height: AppSizes.md),
                BloodTypeField(
                  value: _bloodType,
                  onChanged: (value) => setState(() => _bloodType = value),
                ),
              ],
            ),
          ),
          BottomActionBar(
            child: CustomButton(
              text: 'حفظ التعديلات',
              onPressed: () => savePersonalInfo(
                context,
                _formKey,
                name: _nameController.text,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
