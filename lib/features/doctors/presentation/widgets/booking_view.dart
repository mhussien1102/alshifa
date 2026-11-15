import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/widgets/section_title.dart';
import '../../domain/entities/doctor.dart';
import '../cubit/booking_cubit.dart';
import '../cubit/booking_state.dart';
import '../utils/booking_actions.dart';
import 'booking_bottom_bar.dart';
import 'booking_doctor_card.dart';
import 'booking_header.dart';
import 'day_selector.dart';
import 'time_slots_grid.dart';
import 'visit_type_selector.dart';

class BookingView extends StatelessWidget {
  final Doctor doctor;

  const BookingView({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingCubit, BookingState>(
      builder: (context, state) {
        final cubit = context.read<BookingCubit>();
        final slot = state.selectedSlot;

        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.screenPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppSizes.xxl),
                    const BookingHeader(),
                    const SizedBox(height: AppSizes.xl),
                    BookingDoctorCard(doctor: doctor),
                    const SizedBox(height: AppSizes.xl),
                    const SectionTitle('اختر اليوم'),
                    const SizedBox(height: AppSizes.md),
                    DaySelector(
                      days: state.days,
                      selected: state.selectedDay,
                      onSelected: cubit.selectDay,
                    ),
                    const SizedBox(height: AppSizes.xl),
                    const SectionTitle('اختر الوقت'),
                    const SizedBox(height: AppSizes.md),
                    TimeSlotsGrid(
                      slots: state.slots,
                      selected: slot,
                      onSelected: cubit.selectSlot,
                    ),
                    const SizedBox(height: AppSizes.xl),
                    const SectionTitle('نوع الزيارة'),
                    const SizedBox(height: AppSizes.md),
                    VisitTypeSelector(
                      selected: state.visitType,
                      onChanged: cubit.selectVisitType,
                    ),
                    const SizedBox(height: AppSizes.xl),
                  ],
                ),
              ),
            ),
            BookingBottomBar(
              summary: slot == null
                  ? '—'
                  : Formatters.appointmentSummary(state.selectedDay, slot.label),
              onConfirm: () => confirmBooking(context, doctor, state),
            ),
          ],
        );
      },
    );
  }
}