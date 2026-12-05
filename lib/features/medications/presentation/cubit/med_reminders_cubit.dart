import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../data/datasources/med_reminders_sample_data.dart';
import '../../domain/entities/med_reminder.dart';

class MedRemindersState extends Equatable {
  final List<MedReminder> reminders;
  final List<MedDose> doses;

  const MedRemindersState({required this.reminders, required this.doses});

  int get takenCount => doses.where((d) => d.taken).length;

  /// الجرعات اللي تذكيرها شغال بس.
  List<MedDose> get activeDoses {
    final enabled = {
      for (final r in reminders)
        if (r.enabled) r.id,
    };
    return doses.where((d) => enabled.contains(d.reminderId)).toList();
  }

  MedDose? get nextDose {
    for (final dose in activeDoses) {
      if (!dose.taken) return dose;
    }
    return null;
  }

  MedRemindersState copyWith({
    List<MedReminder>? reminders,
    List<MedDose>? doses,
  }) {
    return MedRemindersState(
      reminders: reminders ?? this.reminders,
      doses: doses ?? this.doses,
    );
  }

  @override
  List<Object?> get props => [reminders, doses];
}

// TODO: اربط التذكيرات بإشعارات محلية (flutter_local_notifications).
class MedRemindersCubit extends Cubit<MedRemindersState> {
  MedRemindersCubit()
      : super(
          const MedRemindersState(
            reminders: sampleMedReminders,
            doses: sampleTodayDoses,
          ),
        );

  void toggleReminder(String id, bool enabled) {
    emit(
      state.copyWith(
        reminders: [
          for (final r in state.reminders)
            r.id == id ? r.copyWith(enabled: enabled) : r,
        ],
      ),
    );
  }

  void markTaken(String doseId) {
    emit(
      state.copyWith(
        doses: [
          for (final d in state.doses)
            d.id == doseId ? d.copyWith(taken: true) : d,
        ],
      ),
    );
  }

  void add({required String name, required String time, required String note}) {
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    const palette = ProductColorScheme.values;
    emit(
      state.copyWith(
        reminders: [
          ...state.reminders,
          MedReminder(
            id: id,
            name: name,
            schedule: 'كل يوم · $time',
            colors: palette[state.reminders.length % palette.length],
          ),
        ],
        doses: [
          ...state.doses,
          MedDose(id: 'd$id', reminderId: id, name: name, time: time, note: note),
        ],
      ),
    );
  }
}
