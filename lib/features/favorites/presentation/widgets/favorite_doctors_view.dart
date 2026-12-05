import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../../../doctors/data/datasources/doctors_sample_data.dart';
import '../../../doctors/presentation/utils/doctors_actions.dart';
import '../cubit/favorites_cubit.dart';
import 'favorite_doctor_card.dart';

class FavoriteDoctorsView extends StatelessWidget {
  const FavoriteDoctorsView({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<FavoritesCubit, Set<String>>(
      builder: (context, ids) {
        final doctors = sampleDoctors.where((d) => ids.contains(d.id)).toList();

        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.screenPadding,
            AppSizes.xxl,
            AppSizes.screenPadding,
            AppSizes.xxl,
          ),
          children: [
            const SubPageHeader(title: 'الأطباء المفضلين'),
            const SizedBox(height: AppSizes.lg),
            if (doctors.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: AppSizes.xxxl * 2),
                child: Column(
                  children: [
                    const Icon(
                      LucideIcons.heart,
                      size: 48,
                      color: AppColors.border,
                    ),
                    const SizedBox(height: AppSizes.md),
                    Text(
                      'لسه مفيش أطباء في المفضلة',
                      style: textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            for (final doctor in doctors) ...[
              FavoriteDoctorCard(
                key: ValueKey(doctor.id),
                doctor: doctor,
                onRemove: () =>
                    context.read<FavoritesCubit>().toggle(doctor.id),
                onProfile: () => openDoctorDetails(context, doctor),
                onBook: () => openBooking(context, doctor),
              ),
              const SizedBox(height: AppSizes.md),
            ],
            Text(
              'دوس على القلب في صفحة أي طبيب عشان تضيفه هنا',
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(fontSize: 13),
            ),
          ],
        );
      },
    );
  }
}
