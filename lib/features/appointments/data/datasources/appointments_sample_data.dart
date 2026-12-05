import '../../../doctors/data/datasources/doctors_sample_data.dart';
import '../../../doctors/domain/entities/visit_type.dart';
import '../../domain/entities/appointment.dart';

final sampleAppointments = <Appointment>[
  Appointment(
    id: 'a1',
    doctor: sampleDoctors[0],
    day: DateTime(2026, 10, 25),
    time: '٤:٣٠ م',
    visitType: VisitType.inHospital,
    status: AppointmentStatus.confirmed,
  ),
  Appointment(
    id: 'a2',
    doctor: sampleDoctors[1],
    day: DateTime(2026, 10, 29),
    time: '١٠:٠٠ ص',
    visitType: VisitType.video,
    status: AppointmentStatus.pending,
  ),
  Appointment(
    id: 'a3',
    doctor: sampleDoctors[2],
    day: DateTime(2026, 10, 10),
    time: '١٢:٣٠ م',
    visitType: VisitType.inHospital,
    status: AppointmentStatus.completed,
  ),
  Appointment(
    id: 'a4',
    doctor: sampleDoctors[3],
    day: DateTime(2026, 10, 2),
    time: '٩:٠٠ ص',
    visitType: VisitType.inHospital,
    status: AppointmentStatus.cancelled,
  ),
];
