import 'package:equatable/equatable.dart';

import '../../domain/entities/appointment.dart';

enum AppointmentsTab { upcoming, past }

class AppointmentsState extends Equatable {
  final List<Appointment> appointments;
  final AppointmentsTab tab;

  const AppointmentsState({
    required this.appointments,
    this.tab = AppointmentsTab.upcoming,
  });

  List<Appointment> get visible => appointments
      .where((item) => item.isUpcoming == (tab == AppointmentsTab.upcoming))
      .toList();

  AppointmentsState copyWith({
    List<Appointment>? appointments,
    AppointmentsTab? tab,
  }) {
    return AppointmentsState(
      appointments: appointments ?? this.appointments,
      tab: tab ?? this.tab,
    );
  }

  @override
  List<Object?> get props => [appointments, tab];
}
