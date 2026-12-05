import 'package:flutter/material.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/section_title.dart';

class DoctorNextSlots extends StatelessWidget {
  final List<String> slots;
  final ValueChanged<String> onSelected;
  final VoidCallback onSeeAll;

  const DoctorNextSlots({
    super.key,
    required this.slots,
    required this.onSelected,
    required this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(child: SectionTitle('أقرب المواعيد')),
            TextButton(
              onPressed: onSeeAll,
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text('كل المواعيد'),
            ),
          ],
        ),
        const SizedBox(height: AppSizes.sm + 2),
        Wrap(
          spacing: AppSizes.sm,
          runSpacing: AppSizes.sm,
          children: [
            for (var i = 0; i < slots.length; i++)
              AppChip(
                label: slots[i],
                selected: i == 0,
                onTap: () => onSelected(slots[i]),
              ),
          ],
        ),
      ],
    );
  }
}
