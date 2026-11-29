import 'package:equatable/equatable.dart';

import '../../domain/entities/app_notifications.dart';

class NotificationsState extends Equatable {
  final List<AppNotification> items;

  const NotificationsState({required this.items});

  int get unreadCount => items.where((item) => !item.isRead).length;

  List<AppNotification> inGroup(NotificationGroup group) {
    return items.where((item) => item.group == group).toList();
  }

  @override
  List<Object?> get props => [items];
}