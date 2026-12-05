import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_size.dart';
import '../utils/formaters.dart';

class CountBadge extends StatelessWidget {
  final int count;
  final double size;

  const CountBadge({super.key, required this.count, this.size = 22});

  @override
  Widget build(BuildContext context) {
    final label = count > 9 ? '${Formatters.digits(9)}+' : Formatters.digits(count);

    return Container(
      height: size,
      constraints: BoxConstraints(minWidth: size),
      padding: EdgeInsets.symmetric(
        horizontal: label.length > 1 ? AppSizes.xs : 0,
      ),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.error,
        borderRadius: BorderRadius.circular(size / 2),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: size * 0.55,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              height: 1,
            ),
      ),
    );
  }
}
