import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/utils/navigation_actions.dart';
import '../../../../core/widgets/initial_avatar.dart';
import '../../domain/entities/doctor.dart';
import '../../domain/entities/doctor_profile.dart';
import '../../../favorites/presentation/cubit/favorites_cubit.dart';

class DoctorDetailsHeader extends StatefulWidget {
  final Doctor doctor;
  final DoctorProfile profile;

  const DoctorDetailsHeader({
    super.key,
    required this.doctor,
    required this.profile,
  });

  @override
  State<DoctorDetailsHeader> createState() => _DoctorDetailsHeaderState();
}

class _DoctorDetailsHeaderState extends State<DoctorDetailsHeader> {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final profile = widget.profile;
    final isFavorite = context.select<FavoritesCubit, bool>(
      (cubit) => cubit.state.contains(widget.doctor.id),
    );
    final rating = Formatters.digits(profile.rating.toStringAsFixed(1))
        .replaceAll('.', '٫');

    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSizes.screenPadding,
        MediaQuery.paddingOf(context).top + AppSizes.xxl,
        AppSizes.screenPadding,
        AppSizes.xxl + AppSizes.xs,
      ),
      decoration: const BoxDecoration(
        color: AppColors.primaryDark,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(AppSizes.radiusHero),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _HeaderButton(
                icon: LucideIcons.chevronRight,
                tooltip: 'رجوع',
                onPressed: () => goBack(context),
              ),
              _HeaderButton(
                icon: LucideIcons.heart,
                tooltip: 'المفضلة',
                filled: isFavorite,
                onPressed: () =>
                    context.read<FavoritesCubit>().toggle(widget.doctor.id),
              ),
            ],
          ),
          const SizedBox(height: AppSizes.lg + 2),
          Row(
            children: [
              InitialAvatar(
                name: widget.doctor.name,
                size: AppSizes.iconTileLarge,
              ),
              const SizedBox(width: AppSizes.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.doctor.name,
                      style: textTheme.headlineMedium?.copyWith(
                        fontSize: 22,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      widget.doctor.specialty,
                      style: textTheme.bodyMedium?.copyWith(
                        fontSize: 15,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                    const SizedBox(height: AppSizes.xs / 2),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 18,
                          color: AppColors.accent,
                        ),
                        const SizedBox(width: AppSizes.xs),
                        Flexible(
                          child: Text(
                            '$rating · ${Formatters.digits(profile.reviewsCount)} تقييم',
                            style: textTheme.labelLarge?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeaderButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final bool filled;

  const _HeaderButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.filled = false,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.white.withValues(alpha: 0.15),
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox(
            width: AppSizes.backButton,
            height: AppSizes.backButton,
            child: Icon(
              filled ? Icons.favorite_rounded : icon,
              size: 22,
              color: filled ? AppColors.accent : Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
