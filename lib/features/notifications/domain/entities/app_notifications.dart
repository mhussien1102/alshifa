import 'package:equatable/equatable.dart';

enum NotificationType { medicine, lab, appointment, message, reminder }

enum NotificationGroup { today, yesterday }

class AppNotification extends Equatable {
  final String id;
  final NotificationType type;
  final NotificationGroup group;
  final String title;
  final String body;
  final String? source;
  final String timeLabel;
  final bool isRead;

  const AppNotification({
    required this.id,
    required this.type,
    required this.group,
    required this.title,
    required this.body,
    required this.timeLabel,
    this.source,
    this.isRead = false,
  });

  String get meta => source == null ? timeLabel : '$source · $timeLabel';

  AppNotification copyWith({bool? isRead}) {
    return AppNotification(
      id: id,
      type: type,
      group: group,
      title: title,
      body: body,
      source: source,
      timeLabel: timeLabel,
      isRead: isRead ?? this.isRead,
    );
  }

  @override
  List<Object?> get props =>
      [id, type, group, title, body, source, timeLabel, isRead];
}