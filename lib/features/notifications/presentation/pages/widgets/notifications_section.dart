import 'package:flutter/material.dart';

import '../../../../../core/constants/app_size.dart';
import '../../../domain/entities/app_notifications.dart';
import 'notification_card.dart';

class NotificationsSection extends StatelessWidget {
  final String title;
  final List<AppNotification> items;
  final ValueChanged<String> onOpen;

  const NotificationsSection({
    super.key,
    required this.title,
    required this.items,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 15),
        ),
        const SizedBox(height: AppSizes.sm),
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSizes.md),
          NotificationCard(
            key: ValueKey(items[i].id),
            notification: items[i],
            onTap: () => onOpen(items[i].id),
          ),
        ],
      ],
    );
  }
}