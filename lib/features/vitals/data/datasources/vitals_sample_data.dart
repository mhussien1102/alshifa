import '../../domain/entities/vital_reading.dart';

/// أيام الأسبوع على محور الرسم (الأقدم الأول).
const vitalChartDays = ['السبت', 'الأحد', 'الاتنين', 'التلات', 'الأربع', 'الخميس', 'الجمعة'];

List<VitalReading> _week(
  VitalType type,
  List<double> values,
  String Function(double) display,
) {
  return [
    for (var i = 0; i < values.length; i++)
      VitalReading(
        id: '${type.name}$i',
        type: type,
        display: display(values[i]),
        value: values[i],
        dayLabel: i == values.length - 1
            ? 'النهارده'
            : i == values.length - 2
                ? 'امبارح'
                : vitalChartDays[i],
        timeLabel: '٩:٠٠ ص',
      ),
  ];
}

// TODO: القراءات الحقيقية هتيجي من الـ API أو من أجهزة القياس.
final sampleVitals = <VitalType, List<VitalReading>>{
  VitalType.pressure: _week(
    VitalType.pressure,
    [118, 124, 121, 130, 126, 122, 119],
    (v) => '${v.toInt()}/${(v * 0.65).round()}',
  ),
  VitalType.sugar: _week(
    VitalType.sugar,
    [102, 110, 98, 125, 115, 108, 104],
    (v) => '${v.toInt()}',
  ),
  VitalType.weight: _week(
    VitalType.weight,
    [82, 81.8, 81.5, 81.6, 81.2, 81, 80.8],
    (v) => v.toStringAsFixed(1),
  ),
  VitalType.pulse: _week(
    VitalType.pulse,
    [72, 75, 70, 78, 74, 71, 73],
    (v) => '${v.toInt()}',
  ),
};
