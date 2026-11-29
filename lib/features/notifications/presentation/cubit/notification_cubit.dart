import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasources/notifications_sample_data.dart';
import 'notification_state.dart';
class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit()
      : super(NotificationsState(items: sampleNotifications));

  void markAsRead(String id) {
    emit(
      NotificationsState(
        items: [
          for (final item in state.items)
            item.id == id ? item.copyWith(isRead: true) : item,
        ],
      ),
    );
  }

  void markAllAsRead() {
    emit(
      NotificationsState(
        items: [for (final item in state.items) item.copyWith(isRead: true)],
      ),
    );
  }
}