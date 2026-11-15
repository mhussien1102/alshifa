import 'package:equatable/equatable.dart';

import '../../domain/entities/time_slot.dart';
import '../../domain/entities/visit_type.dart';

class BookingState extends Equatable {
  final List<DateTime> days;
  final DateTime selectedDay;
  final List<TimeSlot> slots;
  final TimeSlot? selectedSlot;
  final VisitType visitType;

  const BookingState({
    required this.days,
    required this.selectedDay,
    required this.slots,
    required this.selectedSlot,
    required this.visitType,
  });

  BookingState copyWith({TimeSlot? selectedSlot, VisitType? visitType}) {
    return BookingState(
      days: days,
      selectedDay: selectedDay,
      slots: slots,
      selectedSlot: selectedSlot ?? this.selectedSlot,
      visitType: visitType ?? this.visitType,
    );
  }

  @override
  List<Object?> get props => [days, selectedDay, slots, selectedSlot, visitType];
}