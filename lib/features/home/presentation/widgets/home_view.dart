import 'package:flutter/material.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../../../doctors/presentation/widgets/doctor_category_chips.dart';
import '../../data/datasources/home_sample_data.dart';
import '../utils/home_actions.dart';
import 'emergency_card.dart';
import 'home_header.dart';
import 'home_section_header.dart';
import 'quick_actions.dart';
import 'upcoming_appointment_card.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    const padding = EdgeInsets.symmetric(horizontal: AppSizes.screenPadding);

    return ListView(
      padding: const EdgeInsets.only(top: AppSizes.xxl, bottom: AppSizes.xxl),
      children: [
        const Padding(padding: padding, child: HomeHeader()),
        const SizedBox(height: AppSizes.xl),
        Padding(
          padding: padding,
          child: GestureDetector(
            onTap: () => openDoctorsTab(context),
            child: const AbsorbPointer(
              child: AppSearchBar(hint: 'ابحث عن طبيب أو تخصص'),
            ),
          ),
        ),
        const SizedBox(height: AppSizes.xxl),
        Padding(
          padding: padding,
          child: EmergencyCard(onCall: () => callEmergency(context)),
        ),
        const SizedBox(height: AppSizes.xxl),
        const Padding(padding: padding, child: QuickActions()),
        const SizedBox(height: AppSizes.xxl),
        Padding(
          padding: padding,
          child: UpcomingAppointmentCard(
            appointment: sampleUpcomingAppointment,
            onTap: () => openAppointments(context),
          ),
        ),
        const SizedBox(height: AppSizes.xxl),
        Padding(
          padding: padding,
          child: HomeSectionHeader(
            title: 'الأقسام',
            onSeeAll: () => openDoctorsTab(context),
          ),
        ),
        const SizedBox(height: AppSizes.md),
        DoctorCategoryChips(
          categories: homeCategories,
          selected: '',
          onSelected: (_) => openDoctorsTab(context),
        ),
      ],
    );
  }
}
