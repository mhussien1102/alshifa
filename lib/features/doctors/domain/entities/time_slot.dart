import 'package:equatable/equatable.dart';

class TimeSlot extends Equatable {
  final String label;
  final bool isAvailable;

  const TimeSlot({required this.label, required this.isAvailable});

  @override
  List<Object?> get props => [label, isAvailable];
}