import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_size.dart';
import '../../../domain/entities/app_notifications.dart';
import '../../cubit/notification_cubit.dart';
import '../../cubit/notification_state.dart';
import 'notification_header.dart';
import 'notifications_empty_state.dart';
import 'notifications_section.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationsCubit, NotificationsState>(
      builder: (context, state) {
        final cubit = context.read<NotificationsCubit>();
        final today = state.inGroup(NotificationGroup.today);
        final yesterday = state.inGroup(NotificationGroup.yesterday);

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.screenPadding,
              ),
              child: Column(
                children: [
                  const SizedBox(height: AppSizes.xxl),
                  NotificationsHeader(
                    unreadCount: state.unreadCount,
                    onMarkAllRead: cubit.markAllAsRead,
                  ),
                  const SizedBox(height: AppSizes.lg),
                ],
              ),
            ),
            Expanded(
              child: state.items.isEmpty
                  ? const NotificationsEmptyState()
                  : ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSizes.screenPadding,
                  0,
                  AppSizes.screenPadding,
                  AppSizes.xxl,
                ),
                children: [
                  if (today.isNotEmpty)
                    NotificationsSection(
                      title: 'اليوم',
                      items: today,
                      onOpen: cubit.markAsRead,
                    ),
                  if (today.isNotEmpty && yesterday.isNotEmpty)
                    const SizedBox(height: AppSizes.lg),
                  if (yesterday.isNotEmpty)
                    NotificationsSection(
                      title: 'أمس',
                      items: yesterday,
                      onOpen: cubit.markAsRead,
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}