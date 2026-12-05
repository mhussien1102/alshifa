import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/app_switch.dart';
import '../../../../core/widgets/icon_tile.dart';
import '../../domain/entities/med_reminder.dart';

class ReminderTile extends StatelessWidget {
  final MedReminder reminder;
  final ValueChanged<bool> onChanged;

  const ReminderTile({
    super.key,
    required this.reminder,
    required this.onChanged,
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
          IconTile(
            icon: LucideIcons.pill,
            size: 44,
            iconSize: 22,
            background: reminder.colors.background,
            iconColor: reminder.colors.icon,
          ),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reminder.name,
                  style: textTheme.titleMedium?.copyWith(fontSize: 15),
                ),
                Text(
                  reminder.schedule,
                  style: textTheme.bodyMedium?.copyWith(fontSize: 13),
                ),
              ],
            ),
          ),
          AppSwitch(value: reminder.enabled, onChanged: onChanged),
        ],
      ),
    );
  }
}
