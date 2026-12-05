import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/shell/drawer_actions.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../auth/domain/entities/user_summary.dart';
import '../../../auth/presentation/cubit/user_cubit.dart';
import 'profile_header.dart';
import 'profile_menu.dart';
import 'profile_summary_card.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.screenPadding,
        AppSizes.xxl,
        AppSizes.screenPadding,
        AppSizes.xxl,
      ),
      children: [
        const ProfileHeader(),
        const SizedBox(height: AppSizes.lg),
        BlocBuilder<UserCubit, UserSummary>(
          builder: (context, user) => ProfileSummaryCard(user: user),
        ),
        const SizedBox(height: AppSizes.xl),
        const ProfileMenu(),
        const SizedBox(height: AppSizes.xl),
        CustomButton(
          text: 'تسجيل الخروج',
          type: CustomButtonType.danger,
          onPressed: () => logout(context),
        ),
      ],
    );
  }
}
