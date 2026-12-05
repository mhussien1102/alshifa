import 'package:equatable/equatable.dart';

enum RecordCategory { labs, radiology, prescriptions }

enum RecordStatus { ready, processing }

class MedicalRecord extends Equatable {
  final String id;
  final RecordCategory category;
  final String title;
  final DateTime date;
  final RecordStatus status;
  final String? doctorName;

  const MedicalRecord({
    required this.id,
    required this.category,
    required this.title,
    required this.date,
    required this.status,
    this.doctorName,
  });

  bool get isReady => status == RecordStatus.ready;

  @override
  List<Object?> get props => [id, category, title, date, status, doctorName];
}
