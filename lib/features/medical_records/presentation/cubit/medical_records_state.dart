import 'package:equatable/equatable.dart';

import '../../domain/entities/medical_record.dart';

class MedicalRecordsState extends Equatable {
  final List<MedicalRecord> records;
  final RecordCategory category;

  const MedicalRecordsState({
    required this.records,
    this.category = RecordCategory.labs,
  });

  List<MedicalRecord> get visibleRecords =>
      records.where((record) => record.category == category).toList();

  MedicalRecordsState copyWith({RecordCategory? category}) {
    return MedicalRecordsState(
      records: records,
      category: category ?? this.category,
    );
  }

  @override
  List<Object?> get props => [records, category];
}
