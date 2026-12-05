import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasources/medical_records_sample_data.dart';
import '../../domain/entities/medical_record.dart';
import 'medical_records_state.dart';

class MedicalRecordsCubit extends Cubit<MedicalRecordsState> {
  MedicalRecordsCubit()
      : super(MedicalRecordsState(records: sampleMedicalRecords));

  void selectCategory(RecordCategory category) {
    if (category == state.category) return;
    emit(state.copyWith(category: category));
  }
}
