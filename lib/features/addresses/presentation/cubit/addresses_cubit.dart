import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasources/addresses_sample_data.dart';
import '../../domain/entities/address.dart';

class AddressesCubit extends Cubit<List<Address>> {
  AddressesCubit() : super(sampleAddresses);

  void setDefault(String id) {
    emit([for (final a in state) a.copyWith(isDefault: a.id == id)]);
  }

  void save(Address address) {
    final exists = state.any((a) => a.id == address.id);
    final isFirst = state.isEmpty;
    emit(
      exists
          ? [for (final a in state) a.id == address.id ? address : a]
          : [...state, address.copyWith(isDefault: isFirst)],
    );
  }

  void remove(String id) {
    final removed = state.firstWhere((a) => a.id == id);
    final rest = state.where((a) => a.id != id).toList();
    if (removed.isDefault && rest.isNotEmpty) {
      rest[0] = rest[0].copyWith(isDefault: true);
    }
    emit(rest);
  }
}
