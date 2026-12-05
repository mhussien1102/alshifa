import 'package:equatable/equatable.dart';

class DoctorProfile extends Equatable {
  final double rating;
  final int reviewsCount;
  final int experienceYears;
  final int patientsCount;
  final int consultationMinutes;
  final num price;
  final String about;
  final String clinic;
  final String workingDays;
  final List<String> nextSlots;

  const DoctorProfile({
    required this.rating,
    required this.reviewsCount,
    required this.experienceYears,
    required this.patientsCount,
    required this.consultationMinutes,
    required this.price,
    required this.about,
    required this.clinic,
    required this.workingDays,
    required this.nextSlots,
  });

  @override
  List<Object?> get props => [
        rating,
        reviewsCount,
        experienceYears,
        patientsCount,
        consultationMinutes,
        price,
        about,
        clinic,
        workingDays,
        nextSlots,
      ];
}
