import 'package:equatable/equatable.dart';

class PrescribedMedicine extends Equatable {
  final String name;
  final String form;
  final String dosage;
  final List<String> timings;
  final String duration;
  final bool isTablet;

  const PrescribedMedicine({
    required this.name,
    required this.form,
    required this.dosage,
    required this.timings,
    required this.duration,
    this.isTablet = true,
  });

  @override
  List<Object?> get props => [name, form, dosage, timings, duration, isTablet];
}

class Prescription extends Equatable {
  final String doctorSpecialty;
  final DateTime validUntil;
  final List<PrescribedMedicine> medicines;
  final String? instructions;

  const Prescription({
    required this.doctorSpecialty,
    required this.validUntil,
    required this.medicines,
    this.instructions,
  });

  bool isValidOn(DateTime date) => !date.isAfter(validUntil);

  @override
  List<Object?> get props => [doctorSpecialty, validUntil, medicines, instructions];
}
