import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/initial_avatar.dart';
import '../../../auth/presentation/cubit/user_cubit.dart';

class SelfViewTile extends StatelessWidget {
  final bool cameraOn;

  const SelfViewTile({super.key, required this.cameraOn});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserCubit>().state;

    return Container(
      width: 104,
      height: 140,
      decoration: BoxDecoration(
        color: AppColors.scrim,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: Border.all(color: Colors.white.withValues(alpha: 0.3), width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          cameraOn
              ? InitialAvatar(name: user.name, size: 52)
              : Icon(
                  LucideIcons.videoOff,
                  size: 28,
                  color: Colors.white.withValues(alpha: 0.7),
                ),
          const SizedBox(height: 6),
          Text(
            cameraOn ? 'أنت' : 'الكاميرا مقفولة',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.white.withValues(alpha: 0.8),
                ),
          ),
        ],
      ),
    );
  }
}

