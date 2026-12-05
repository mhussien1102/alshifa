import 'package:equatable/equatable.dart';

import '../../../doctors/domain/entities/doctor.dart';

class UpcomingAppointment extends Equatable {
  final Doctor doctor;
  final DateTime day;
  final String time;
  final bool isConfirmed;

  const UpcomingAppointment({
    required this.doctor,
    required this.day,
    required this.time,
    this.isConfirmed = true,
  });

  @override
  List<Object?> get props => [doctor, day, time, isConfirmed];
}
