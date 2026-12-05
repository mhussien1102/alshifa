import 'package:equatable/equatable.dart';

import '../../../../core/constants/app_colors.dart';

class MedReminder extends Equatable {
  final String id;
  final String name;
  final String schedule;
  final bool enabled;
  final ProductColorScheme colors;

  const MedReminder({
    required this.id,
    required this.name,
    required this.schedule,
    required this.colors,
    this.enabled = true,
  });

  MedReminder copyWith({bool? enabled}) => MedReminder(
        id: id,
        name: name,
        schedule: schedule,
        colors: colors,
        enabled: enabled ?? this.enabled,
      );

  @override
  List<Object?> get props => [id, name, schedule, enabled, colors];
}

/// جرعة واحدة في جدول النهارده.
class MedDose extends Equatable {
  final String id;
  final String reminderId;
  final String name;
  final String time;
  final String note;
  final bool taken;

  const MedDose({
    required this.id,
    required this.reminderId,
    required this.name,
    required this.time,
    required this.note,
    this.taken = false,
  });

  MedDose copyWith({bool? taken}) => MedDose(
        id: id,
        reminderId: reminderId,
        name: name,
        time: time,
        note: note,
        taken: taken ?? this.taken,
      );

  @override
  List<Object?> get props => [id, reminderId, name, time, note, taken];
}
