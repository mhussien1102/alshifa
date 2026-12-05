import 'package:equatable/equatable.dart';

enum LabValueStatus { low, normal, high }

class LabTestResult extends Equatable {
  final String name;
  final String code;
  final String unit;
  final double value;
  final double min;
  final double max;

  const LabTestResult({
    required this.name,
    required this.code,
    required this.unit,
    required this.value,
    required this.min,
    required this.max,
  });

  LabValueStatus get status {
    if (value < min) return LabValueStatus.low;
    if (value > max) return LabValueStatus.high;
    return LabValueStatus.normal;
  }

  @override
  List<Object?> get props => [name, code, unit, value, min, max];
}

class LabReport extends Equatable {
  final String doctorName;
  final List<LabTestResult> results;
  final String? doctorNote;

  const LabReport({
    required this.doctorName,
    required this.results,
    this.doctorNote,
  });

  int countWhere(LabValueStatus status) =>
      results.where((item) => item.status == status).length;

  @override
  List<Object?> get props => [doctorName, results, doctorNote];
}
