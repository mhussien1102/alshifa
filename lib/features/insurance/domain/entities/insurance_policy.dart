import 'package:equatable/equatable.dart';

class InsuranceCoverage extends Equatable {
  final String label;
  final int percent;

  const InsuranceCoverage({required this.label, required this.percent});

  @override
  List<Object?> get props => [label, percent];
}

class InsurancePolicy extends Equatable {
  final String company;
  final String policyNumber;
  final DateTime validUntil;
  final List<InsuranceCoverage> coverages;

  const InsurancePolicy({
    required this.company,
    required this.policyNumber,
    required this.validUntil,
    required this.coverages,
  });

  bool isActiveOn(DateTime date) => !date.isAfter(validUntil);

  @override
  List<Object?> get props => [company, policyNumber, validUntil, coverages];
}
