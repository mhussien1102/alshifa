import 'package:flutter/material.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/vital_reading.dart';
import '../utils/vital_ui.dart';

class ReadingTile extends StatelessWidget {
  final VitalReading reading;

  const ReadingTile({super.key, required this.reading});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final status = reading.status;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.lg,
        vertical: AppSizes.md,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: reading.display,
                        style: textTheme.titleMedium,
                      ),
                      TextSpan(
                        text: '  ${reading.type.unit}',
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Text(
                  '${reading.dayLabel} · ${reading.timeLabel}',
                  style: textTheme.bodyMedium?.copyWith(fontSize: 13),
                ),
              ],
            ),
          ),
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
