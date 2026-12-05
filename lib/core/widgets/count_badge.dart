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
    return Container(
      constraints: BoxConstraints(minWidth: size, minHeight: size),
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.xs),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.error,
        borderRadius: BorderRadius.circular(AppSizes.radiusPill),
      ),
      child: Text(
        Formatters.digits(count),
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          fontSize: size * 0.55,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          height: 1.2,
        ),
      ),
    );
  }
}