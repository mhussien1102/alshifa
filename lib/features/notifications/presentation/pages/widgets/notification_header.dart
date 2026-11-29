import 'package:flutter/material.dart';

import '../../../../../core/constants/app_size.dart';
import '../../../../../core/widgets/app_back_button.dart';


class NotificationsHeader extends StatelessWidget {
  final int unreadCount;
  final VoidCallback onMarkAllRead;

  const NotificationsHeader({
    super.key,
    required this.unreadCount,
    required this.onMarkAllRead,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const AppBackButton(),
        const SizedBox(width: AppSizes.md),
        Text('الإشعارات', style: Theme.of(context).textTheme.headlineMedium),
        const Spacer(),
        TextButton(
          onPressed: unreadCount == 0 ? null : onMarkAllRead,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: const Text('تحديد الكل كمقروء'),
        ),
      ],
    );
  }
}