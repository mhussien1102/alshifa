import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/vital_reading.dart';
import '../utils/vital_ui.dart';

class LatestReadingCard extends StatelessWidget {
  final VitalReading reading;

  const LatestReadingCard({super.key, required this.reading});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final muted = Colors.white.withValues(alpha: 0.8);
    final status = reading.status;

    return Container(
      padding: const EdgeInsets.all(AppSizes.lg + 2),
      decoration: BoxDecoration(
        color: AppColors.primaryDark,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(reading.type.icon, size: 26, color: Colors.white),
          ),
          const SizedBox(width: AppSizes.md + 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'آخر قراءة · ${reading.dayLabel} ${reading.timeLabel}',
                  style: textTheme.bodyMedium?.copyWith(color: muted),
                ),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.end,
                  spacing: AppSizes.xs + 2,
                  children: [
                    Text(
                      reading.display,
                      textDirection: TextDirection.ltr,
                      style: textTheme.headlineLarge?.copyWith(
                        fontSize: 30,
                        color: Colors.white,
                        height: 1.2,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        reading.type.unit,
                        style: textTheme.bodyMedium?.copyWith(color: muted),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (status != VitalStatus.none)
            StatusBadge(
              text: status.label,
              background: status.background,
              color: status.color,
            ),
        ],
      ),
    );
  }
}
