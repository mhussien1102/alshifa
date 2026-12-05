import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/shell/widgets/app_header_actions.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/initial_avatar.dart';
import '../../../auth/domain/entities/user_summary.dart';
import '../../../auth/presentation/cubit/user_cubit.dart';
import '../utils/home_actions.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<UserCubit, UserSummary>(
      builder: (context, user) {
        return Row(
          children: [
            InitialAvatar(name: user.name, size: AppSizes.homeAvatar),
            const SizedBox(width: AppSizes.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    greetingFor(DateTime.now()),
                    style: textTheme.bodyMedium?.copyWith(fontSize: 14),
                  ),
                  Text(
                    user.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleMedium?.copyWith(fontSize: 20),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSizes.sm),
            const AppHeaderActions(),
          ],
        );
      },
    );
  }
}
