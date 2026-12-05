import '../../../../core/utils/formaters.dart';

String chatTime(DateTime time) {
  final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
  final minute = time.minute.toString().padLeft(2, '0');
  final period = time.hour < 12 ? 'ص' : 'م';
  return '${Formatters.digits('$hour:$minute')} $period';
}
