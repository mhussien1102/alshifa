import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasources/vitals_sample_data.dart';
import '../../domain/entities/vital_reading.dart';

class VitalsState extends Equatable {
  final VitalType selected;
  final Map<VitalType, List<VitalReading>> readings;

  const VitalsState({required this.selected, required this.readings});

  /// القراءات من الأقدم للأحدث.
  List<VitalReading> get current => readings[selected] ?? const [];

  VitalReading? get latest => current.isEmpty ? null : current.last;

  VitalsState copyWith({
    VitalType? selected,
    Map<VitalType, List<VitalReading>>? readings,
  }) {
    return VitalsState(
      selected: selected ?? this.selected,
      readings: readings ?? this.readings,
    );
  }

  @override
  List<Object?> get props => [selected, readings];
}

class VitalsCubit extends Cubit<VitalsState> {
  VitalsCubit()
      : super(VitalsState(selected: VitalType.pressure, readings: sampleVitals));

  void select(VitalType type) => emit(state.copyWith(selected: type));

  void add({required String display, required double value}) {
    final type = state.selected;
    final reading = VitalReading(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      type: type,
      display: display,
      value: value,
      dayLabel: 'النهارده',
      timeLabel: 'دلوقتي',
    );
    emit(
      state.copyWith(
        readings: {
          ...state.readings,
          type: [...state.current, reading],
        },
      ),
    );
  }
}
