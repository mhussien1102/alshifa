import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/med_reminder.dart';

class DoseTile extends StatelessWidget {
  final MedDose dose;
  final bool isNext;
  final VoidCallback onTaken;

  const DoseTile({
    super.key,
    required this.dose,
    required this.isNext,
    required this.onTaken,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.lg,
        vertical: AppSizes.md,
      ),
      child: Row(
        children: [
          _Marker(taken: dose.taken, isNext: isNext),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(dose.name, style: textTheme.titleMedium?.copyWith(fontSize: 15)),
                Text(
                  '${dose.time} · ${dose.note}',
                  style: textTheme.bodyMedium?.copyWith(fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSizes.sm),
          if (dose.taken)
            const StatusBadge(
              text: 'أخدتها',
              background: Color(0xFFE3F3EA),
              color: Color(0xFF1E6B42),
            )
          else
            SizedBox(
              height: 36,
              child: ElevatedButton(
                onPressed: onTaken,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(0, 36),
                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.md + 2),
                  shape: const StadiumBorder(),
                  textStyle: textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                child: const Text('أخدتها'),
              ),
            ),
        ],
      ),
    );
  }
}

class _Marker extends StatelessWidget {
  final bool taken;
  final bool isNext;

  const _Marker({required this.taken, required this.isNext});

  @override
  Widget build(BuildContext context) {
    if (taken) {
      return Container(
        width: 28,
        height: 28,
        decoration: const BoxDecoration(
          color: AppColors.success,
          shape: BoxShape.circle,
        ),
        child: const Icon(LucideIcons.check, size: 16, color: Colors.white),
      );
    }
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: isNext ? AppColors.primary : AppColors.surface,
        shape: BoxShape.circle,
        border: Border.all(
          color: isNext ? AppColors.primaryTint : AppColors.border,
          width: isNext ? 7 : 2,
        ),
      ),
    );
  }
}
