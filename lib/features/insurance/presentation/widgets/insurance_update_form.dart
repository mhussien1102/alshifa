import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/bottom_action_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/info_banner.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../../../auth/presentation/cubit/user_cubit.dart';
import '../../data/datasources/insurance_sample_data.dart';
import '../utils/insurance_actions.dart';
import 'card_photo_tile.dart';

class InsuranceUpdateForm extends StatefulWidget {
  const InsuranceUpdateForm({super.key});

  @override
  State<InsuranceUpdateForm> createState() => _InsuranceUpdateFormState();
}

class _InsuranceUpdateFormState extends State<InsuranceUpdateForm> {
  final _formKey = GlobalKey<FormState>();
  final _companyController =
      TextEditingController(text: sampleInsurancePolicy.company);
  final _numberController =
      TextEditingController(text: sampleInsurancePolicy.policyNumber);
  late final _holderController =
      TextEditingController(text: context.read<UserCubit>().state.name);
  final _expiryController = TextEditingController(
    text: Formatters.date(sampleInsurancePolicy.validUntil),
  );
  DateTime _expiry = sampleInsurancePolicy.validUntil;
  bool _frontUploaded = true;
  bool _backUploaded = false;

  @override
  void dispose() {
    _companyController.dispose();
    _numberController.dispose();
    _holderController.dispose();
    _expiryController.dispose();
    super.dispose();
  }

  Future<void> _pickExpiry() async {
    final picked = await pickInsuranceExpiry(context, _expiry);
    if (picked == null) return;
    setState(() {
      _expiry = picked;
      _expiryController.text = Formatters.date(picked);
    });
  }

  @override
  Widget build(BuildContext context) {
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
                const SubPageHeader(title: 'تحديث بيانات التأمين'),
                const SizedBox(height: AppSizes.lg),
                CustomTextField(
                  label: 'شركة التأمين',
                  hint: 'اسم شركة التأمين',
                  controller: _companyController,
                  compact: true,
                  validator: (v) => Validators.required(v, 'اسم الشركة'),
                ),
                const SizedBox(height: AppSizes.md),
                CustomTextField(
                  label: 'رقم البوليصة',
                  hint: '0000 0000 0000',
                  controller: _numberController,
                  compact: true,
                  keyboardType: TextInputType.number,
                  validator: (v) => Validators.required(v, 'رقم البوليصة'),
                ),
                const SizedBox(height: AppSizes.md),
                CustomTextField(
                  label: 'المؤمَّن عليه',
                  hint: 'الاسم كما في الكارت',
                  controller: _holderController,
                  compact: true,
                  validator: (v) => Validators.required(v, 'الاسم'),
                ),
                const SizedBox(height: AppSizes.md),
                CustomTextField(
                  label: 'صالحة حتى',
                  hint: 'اختر التاريخ',
                  controller: _expiryController,
                  compact: true,
                  readOnly: true,
                  prefixIcon: LucideIcons.calendar,
                  onTap: _pickExpiry,
                ),
                const SizedBox(height: AppSizes.lg),
                Text('صور كارت التأمين', style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: AppSizes.sm),
                Row(
                  children: [
                    Expanded(
                      child: CardPhotoTile(
                        label: 'صورة الوش',
                        uploaded: _frontUploaded,
                        onTap: () => setState(() => _frontUploaded = !_frontUploaded),
                      ),
                    ),
                    const SizedBox(width: AppSizes.sm + 2),
                    Expanded(
                      child: CardPhotoTile(
                        label: 'صورة الضهر',
                        uploaded: _backUploaded,
                        onTap: () => setState(() => _backUploaded = !_backUploaded),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSizes.lg),
                const InfoBanner(
                  icon: LucideIcons.info,
                  text: 'هنراجع البيانات خلال يوم عمل، وهيوصلك إشعار لما التغطية تتفعّل.',
                ),
              ],
            ),
          ),
          BottomActionBar(
            child: CustomButton(
              text: 'حفظ وإرسال للمراجعة',
              onPressed: () => submitInsuranceUpdate(
                context,
                _formKey,
                photosReady: _frontUploaded && _backUploaded,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
