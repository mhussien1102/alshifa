import 'package:flutter/material.dart';

import '../../../../core/constants/app_size.dart';

import '../../../../core/utils/data_helper.dart';
import '../../../../core/utils/formaters.dart';
import 'day_chip.dart';

class DaySelector extends StatelessWidget {
  final List<DateTime> days;
  final DateTime selected;
  final ValueChanged<DateTime> onSelected;

  const DaySelector({
    super.key,
    required this.days,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    return Row(
      children: [
        for (var i = 0; i < days.length; i++) ...[
          if (i > 0) const SizedBox(width: AppSizes.sm),
          Expanded(
            child: DayChip(
              label: DateHelpers.isSameDay(days[i], now)
                  ? 'اليوم'
                  : Formatters.weekdayName(days[i]),
              number: Formatters.digits(days[i].day),
              selected: DateHelpers.isSameDay(days[i], selected),
              onTap: () => onSelected(days[i]),
            ),
          ),
        ],
      ],
    );
  }
}