import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasources/appointments_sample_data.dart';
import '../../domain/entities/appointment.dart';
import 'appointments_state.dart';

class AppointmentsCubit extends Cubit<AppointmentsState> {
  AppointmentsCubit()
      : super(AppointmentsState(appointments: sampleAppointments));

  void selectTab(AppointmentsTab tab) => emit(state.copyWith(tab: tab));

  void cancel(String id) {
    emit(
      state.copyWith(
        appointments: [
          for (final item in state.appointments)
            item.id == id
                ? item.copyWith(status: AppointmentStatus.cancelled)
                : item,
        ],
      ),
    );
  }
}
