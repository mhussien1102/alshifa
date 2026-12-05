import 'package:flutter/material.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/widgets/bottom_action_bar.dart';
import '../../../../core/widgets/custom_button.dart';

class DoctorDetailsBottomBar extends StatelessWidget {
  final num price;
  final VoidCallback onBook;

  const DoctorDetailsBottomBar({
    super.key,
    required this.price,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BottomActionBar(
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('سعر الكشف', style: textTheme.bodySmall?.copyWith(fontSize: 13)),
              Text(
                Formatters.price(price),
                style: textTheme.titleMedium?.copyWith(
                  fontSize: 22,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(width: AppSizes.lg),
          Expanded(
            child: CustomButton(text: 'احجز موعد', onPressed: onBook),
          ),
        ],
      ),
    );
  }
}
