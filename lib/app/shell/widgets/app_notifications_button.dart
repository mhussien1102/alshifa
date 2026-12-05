import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/widgets/app_circle_button.dart';
import '../../../core/widgets/count_badge.dart';
import '../../../features/notifications/presentation/cubit/notification_cubit.dart';
import '../../../features/notifications/presentation/cubit/notification_state.dart';
import '../shell_actions.dart';

class AppNotificationsButton extends StatelessWidget {
  const AppNotificationsButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationsCubit, NotificationsState>(
      builder: (context, state) {
        return Stack(
          clipBehavior: Clip.none,
          children: [
            AppCircleButton(
              icon: LucideIcons.bell,
              onPressed: () => openNotifications(context),
            ),
            if (state.unreadCount > 0)
              Positioned(
                left: -2,
                top: -2,
                child: CountBadge(count: state.unreadCount, size: 18),
              ),
          ],
        );
      },
    );
  }
}