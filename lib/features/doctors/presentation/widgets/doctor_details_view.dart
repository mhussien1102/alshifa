import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/section_title.dart';
import '../../domain/entities/doctor.dart';
import '../../domain/entities/doctor_profile.dart';
import '../utils/doctors_actions.dart';
import 'doctor_details_bottom_bar.dart';
import 'doctor_details_header.dart';
import 'doctor_info_rows.dart';
import 'doctor_next_slots.dart';
import 'doctor_stats_row.dart';

class DoctorDetailsView extends StatelessWidget {
  final Doctor doctor;
  final DoctorProfile profile;

  const DoctorDetailsView({
    super.key,
    required this.doctor,
    required this.profile,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DoctorDetailsHeader(doctor: doctor, profile: profile),
              Padding(
                padding: const EdgeInsets.all(AppSizes.screenPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DoctorStatsRow(profile: profile),
                    const SizedBox(height: AppSizes.xl),
                    const SectionTitle('عن الطبيب'),
                    const SizedBox(height: AppSizes.sm),
                    Text(
                      profile.about,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontSize: 15),
                    ),
                    const SizedBox(height: AppSizes.xl),
                    DoctorInfoRows(
                      rows: [
                        (LucideIcons.mapPin, 'العيادة', profile.clinic),
                        (LucideIcons.calendar, 'أيام العمل', profile.workingDays),
                      ],
                    ),
                    const SizedBox(height: AppSizes.xl),
                    DoctorNextSlots(
                      slots: profile.nextSlots,
                      onSelected: (_) => openBooking(context, doctor),
                      onSeeAll: () => openBooking(context, doctor),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        DoctorDetailsBottomBar(
          price: profile.price,
          onBook: () => openBooking(context, doctor),
        ),
      ],
    );
  }
}
