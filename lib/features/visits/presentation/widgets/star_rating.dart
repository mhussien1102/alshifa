import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/formaters.dart';

class StarRating extends StatelessWidget {
  final int value;
  final ValueChanged<int> onChanged;

  const StarRating({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 1; i <= 5; i++)
          IconButton(
            tooltip: '${Formatters.digits(i)} من ٥',
            isSelected: i <= value,
            onPressed: () => onChanged(i),
            iconSize: 40,
            padding: const EdgeInsets.all(2),
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            icon: Icon(
              Icons.star_rounded,
              color: i <= value ? AppColors.accent : AppColors.disabledFill,
            ),
          ),
      ],
    );
  }
}
