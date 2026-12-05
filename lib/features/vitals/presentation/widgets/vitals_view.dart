import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../../../../core/widgets/tinted_icon_button.dart';
import '../../domain/entities/vital_reading.dart';
import '../cubit/vitals_cubit.dart';
import '../utils/vitals_actions.dart';
import 'latest_reading_card.dart';
import 'reading_tile.dart';
import 'vitals_chart_card.dart';

class VitalsView extends StatelessWidget {
  const VitalsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VitalsCubit, VitalsState>(
      builder: (context, state) {
        final latest = state.latest;
        final recent = state.current.reversed.take(5).toList();

        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.screenPadding,
            AppSizes.xxl,
            AppSizes.screenPadding,
            AppSizes.xxl,
          ),
          children: [
            SubPageHeader(
              title: 'القياسات الحيوية',
              trailing: TintedIconButton(
                icon: LucideIcons.plus,
                tooltip: 'إضافة قراءة',
                background: AppColors.primary,
                color: Colors.white,
                onPressed: () => openAddReading(context),
              ),
            ),
            const SizedBox(height: AppSizes.lg),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final type in VitalType.values) ...[
                    AppChip(
                      label: type.label,
                      selected: type == state.selected,
                      onTap: () => context.read<VitalsCubit>().select(type),
                    ),
                    const SizedBox(width: AppSizes.sm),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppSizes.md),
            if (latest != null) LatestReadingCard(reading: latest),
            const SizedBox(height: AppSizes.md),
            VitalsChartCard(
              type: state.selected,
              readings: state.current.length > 7
                  ? state.current.sublist(state.current.length - 7)
                  : state.current,
            ),
            const SizedBox(height: AppSizes.xl),
            const SectionTitle('القراءات'),
            const SizedBox(height: AppSizes.md),
            GroupedCard(
              children: [
                for (final reading in recent)
                  ReadingTile(key: ValueKey(reading.id), reading: reading),
              ],
            ),
            const SizedBox(height: AppSizes.md),
            Text(
              'القراءات دي للمتابعة بس، ومش بديل عن رأي الطبيب.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        );
      },
    );
  }
}
