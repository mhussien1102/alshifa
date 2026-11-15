import '../../domain/entities/time_slot.dart';

const _slotLabels = [
  '٤:٣٠ م',
  '٥:٠٠ م',
  '٥:٣٠ م',
  '٦:٠٠ م',
  '٦:٣٠ م',
  '٧:٠٠ م',
];

List<DateTime> upcomingDays(DateTime from, {int count = 5}) {
  final days = <DateTime>[];
  var cursor = DateTime(from.year, from.month, from.day);
  while (days.length < count) {
    if (cursor.weekday != DateTime.friday) days.add(cursor);
    cursor = DateTime(cursor.year, cursor.month, cursor.day + 1);
  }
  return days;
}

List<TimeSlot> slotsFor(DateTime day) {
  return [
    for (var i = 0; i < _slotLabels.length; i++)
      TimeSlot(label: _slotLabels[i], isAvailable: (day.day + i) % 5 != 1),
  ];
}