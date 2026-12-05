import 'package:equatable/equatable.dart';

class RadiologyReport extends Equatable {
  final String radiologistName;
  final int imagesCount;
  final String findings;
  final String impression;

  const RadiologyReport({
    required this.radiologistName,
    required this.imagesCount,
    required this.findings,
    required this.impression,
  });

  @override
  List<Object?> get props => [radiologistName, imagesCount, findings, impression];
}
