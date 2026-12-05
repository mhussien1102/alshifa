import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../../../../core/widgets/tinted_icon_button.dart';
import '../../../../core/constants/app_colors.dart';
import '../cubit/med_reminders_cubit.dart';
import '../utils/med_reminders_actions.dart';
import 'dose_tile.dart';
import 'doses_progress_card.dart';
import 'reminder_tile.dart';

class MedRemindersView extends StatelessWidget {
  const MedRemindersView({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MedRemindersCubit>();

    return BlocBuilder<MedRemindersCubit, MedRemindersState>(
      builder: (context, state) {
        final doses = state.activeDoses;
        final next = state.nextDose;

        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.screenPadding,
            AppSizes.xxl,
            AppSizes.screenPadding,
            AppSizes.xxl,
          ),
          children: [
            SubPageHeader(
              title: 'تذكير الأدوية',
              trailing: TintedIconButton(
                icon: LucideIcons.plus,
                tooltip: 'إضافة تذكير',
                background: AppColors.primary,
                color: Colors.white,
                onPressed: () => openAddReminder(context),
              ),
            ),
            const SizedBox(height: AppSizes.lg),
            DosesProgressCard(
              taken: doses.where((d) => d.taken).length,
              total: doses.length,
              nextTime: next?.time,
            ),
            const SizedBox(height: AppSizes.xl),
            const SectionTitle('النهارده'),
            const SizedBox(height: AppSizes.md),
            if (doses.isEmpty)
              Text(
                'مفيش جرعات النهارده',
                style: Theme.of(context).textTheme.bodyMedium,
              )
            else
              GroupedCard(
                children: [
                  for (final dose in doses)
                    DoseTile(
                      key: ValueKey(dose.id),
                      dose: dose,
                      isNext: dose.id == next?.id,
                      onTaken: () => cubit.markTaken(dose.id),
                    ),
                ],
              ),
            const SizedBox(height: AppSizes.xl),
            const SectionTitle('كل التذكيرات'),
            const SizedBox(height: AppSizes.md),
            GroupedCard(
              children: [
                for (final reminder in state.reminders)
                  ReminderTile(
                    key: ValueKey(reminder.id),
                    reminder: reminder,
                    onChanged: (value) =>
                        cubit.toggleReminder(reminder.id, value),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}
