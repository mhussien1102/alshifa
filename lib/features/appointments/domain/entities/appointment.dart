import 'package:equatable/equatable.dart';

import '../../../doctors/domain/entities/doctor.dart';
import '../../../doctors/domain/entities/visit_type.dart';

enum AppointmentStatus { confirmed, pending, completed, cancelled }

class Appointment extends Equatable {
  final String id;
  final Doctor doctor;
  final DateTime day;
  final String time;
  final VisitType visitType;
  final AppointmentStatus status;

  const Appointment({
    required this.id,
    required this.doctor,
    required this.day,
    required this.time,
    required this.visitType,
    required this.status,
  });

  bool get isUpcoming =>
      status == AppointmentStatus.confirmed ||
      status == AppointmentStatus.pending;

  Appointment copyWith({AppointmentStatus? status}) {
    return Appointment(
      id: id,
      doctor: doctor,
      day: day,
      time: time,
      visitType: visitType,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [id, doctor, day, time, visitType, status];
}
