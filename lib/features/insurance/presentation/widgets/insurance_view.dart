import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/bottom_action_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/info_banner.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../../../auth/domain/entities/user_summary.dart';
import '../../../auth/presentation/cubit/user_cubit.dart';
import '../../data/datasources/insurance_sample_data.dart';
import '../utils/insurance_actions.dart';
import 'coverage_list.dart';
import 'insurance_card.dart';

class InsuranceView extends StatelessWidget {
  const InsuranceView({super.key});

  @override
  Widget build(BuildContext context) {
    final policy = sampleInsurancePolicy;

    return BlocBuilder<UserCubit, UserSummary>(
      builder: (context, user) {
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
                  const SubPageHeader(title: 'التأمين الطبي'),
                  const SizedBox(height: AppSizes.lg),
                  InsuranceCard(policy: policy, holderName: user.name),
                  const SizedBox(height: AppSizes.lg),
                  const SectionTitle('نسبة التغطية'),
                  const SizedBox(height: AppSizes.sm + 2),
                  CoverageList(coverages: policy.coverages),
                  const SizedBox(height: AppSizes.lg),
                  const InfoBanner(
                    icon: LucideIcons.triangleAlert,
                    tone: InfoBannerTone.warning,
                    text:
                        'اعرض الكارت ده في الاستقبال أو الصيدلية عشان تستفيد من التغطية.',
                  ),
                ],
              ),
            ),
            BottomActionBar(
              child: Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      text: 'تحديث البيانات',
                      type: CustomButtonType.outlined,
                      onPressed: () => updateInsurance(context),
                    ),
                  ),
                  const SizedBox(width: AppSizes.sm),
                  Expanded(
                    child: CustomButton(
                      text: 'عرض الكارت',
                      onPressed: () =>
                          showInsuranceCard(context, policy, user),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
