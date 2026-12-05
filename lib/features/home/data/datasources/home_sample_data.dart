import '../../../doctors/data/datasources/doctors_sample_data.dart';
import '../../domain/entities/upcoming_appointment.dart';

const emergencyPhoneNumber = '123';

final sampleUpcomingAppointment = UpcomingAppointment(
  doctor: sampleDoctors.first,
  day: DateTime(2026, 10, 25),
  time: '٤:٣٠ م',
);

final homeCategories = doctorCategories
    .where((category) => category != doctorCategoryAll)
    .toList();
