import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasources/booking_sample_data.dart';
import '../../domain/entities/time_slot.dart';
import '../../domain/entities/visit_type.dart';
import 'booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
  BookingCubit() : super(_initialState());

  static BookingState _initialState() {
    final days = upcomingDays(DateTime.now());
    final slots = slotsFor(days.first);
    return BookingState(
      days: days,
      selectedDay: days.first,
      slots: slots,
      selectedSlot: _firstAvailable(slots),
      visitType: VisitType.inHospital,
    );
  }

  static TimeSlot? _firstAvailable(List<TimeSlot> slots) {
    for (final slot in slots) {
      if (slot.isAvailable) return slot;
    }
    return null;
  }

  void selectDay(DateTime day) {
    final slots = slotsFor(day);
    emit(
      BookingState(
        days: state.days,
        selectedDay: day,
        slots: slots,
        selectedSlot: _firstAvailable(slots),
        visitType: state.visitType,
      ),
    );
  }

  void selectSlot(TimeSlot slot) {
    if (!slot.isAvailable) return;
    emit(state.copyWith(selectedSlot: slot));
  }

  void selectVisitType(VisitType type) {
    emit(state.copyWith(visitType: type));
  }
}