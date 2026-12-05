import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasources/emergency_contacts_sample_data.dart';
import '../../domain/entities/emergency_contact.dart';

class EmergencyContactsCubit extends Cubit<List<EmergencyContact>> {
  EmergencyContactsCubit() : super(sampleEmergencyContacts);

  bool get canAdd => state.length < maxEmergencyContacts;

  void save(EmergencyContact contact) {
    final exists = state.any((item) => item.id == contact.id);
    final updated = exists
        ? [for (final item in state) item.id == contact.id ? contact : item]
        : [...state, contact.copyWith(isPrimary: state.isEmpty)];
    emit(updated);
  }

  void remove(String id) {
    final remaining = state.where((item) => item.id != id).toList();
    if (remaining.isNotEmpty && !remaining.any((item) => item.isPrimary)) {
      remaining[0] = remaining[0].copyWith(isPrimary: true);
    }
    emit(remaining);
  }
}
