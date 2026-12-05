import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_segmented_tabs.dart';
import '../../../../core/widgets/bottom_action_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../cubit/appointments_cubit.dart';
import '../cubit/appointments_state.dart';
import '../utils/appointment_ui.dart';
import '../utils/appointments_actions.dart';
import 'appointment_card.dart';

class AppointmentsView extends StatelessWidget {
  const AppointmentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppointmentsCubit, AppointmentsState>(
      builder: (context, state) {
        final items = state.visible;

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSizes.screenPadding,
                AppSizes.xxl,
                AppSizes.screenPadding,
                AppSizes.lg,
              ),
              child: Column(
                children: [
                  const SubPageHeader(title: 'مواعيدي'),
                  const SizedBox(height: AppSizes.lg),
                  AppSegmentedTabs<AppointmentsTab>(
                    values: AppointmentsTab.values,
                    selected: state.tab,
                    labelOf: (tab) => tab.label,
                    onSelected: context.read<AppointmentsCubit>().selectTab,
                  ),
                ],
              ),
            ),
            Expanded(
              child: items.isEmpty
                  ? Center(
                      child: Text(
                        state.tab.emptyMessage,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontSize: 15),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(
                        AppSizes.screenPadding,
                        0,
                        AppSizes.screenPadding,
                        AppSizes.lg,
                      ),
                      itemCount: items.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: AppSizes.md),
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return AppointmentCard(
                          key: ValueKey(item.id),
                          appointment: item,
                          onReschedule: () =>
                              rescheduleAppointment(context, item),
                          onCancel: () => cancelAppointment(context, item),
                          onSummary: () => openVisitSummary(context, item),
                        );
                      },
                    ),
            ),
            BottomActionBar(
              child: CustomButton(
                text: 'حجز موعد جديد',
                onPressed: () => bookNewAppointment(context),
              ),
            ),
          ],
        );
      },
    );
  }
}
