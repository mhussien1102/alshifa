import 'package:flutter/material.dart';

import '../../../../core/constants/app_size.dart';
import '../../domain/entities/time_slot.dart';
import 'time_slot_chip.dart';

class TimeSlotsGrid extends StatelessWidget {
  final List<TimeSlot> slots;
  final TimeSlot? selected;
  final ValueChanged<TimeSlot> onSelected;

  const TimeSlotsGrid({
    super.key,
    required this.slots,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: slots.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: AppSizes.sm,
        crossAxisSpacing: AppSizes.sm,
        mainAxisExtent: AppSizes.secondaryButtonHeight,
      ),
      itemBuilder: (context, index) {
        final slot = slots[index];
        return TimeSlotChip(
          slot: slot,
          selected: slot == selected,
          onTap: () => onSelected(slot),
        );
      },
    );
  }
}