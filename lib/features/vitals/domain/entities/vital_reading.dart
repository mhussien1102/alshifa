import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

enum VitalType {
  pressure('ضغط الدم', 'ملم زئبق', LucideIcons.activity, 90, 120),
  sugar('السكر', 'ملجم/دسل', LucideIcons.droplet, 70, 140),
  weight('الوزن', 'كجم', LucideIcons.scale, null, null),
  pulse('النبض', 'نبضة/دقيقة', LucideIcons.heartPulse, 60, 100);

  const VitalType(this.label, this.unit, this.icon, this.normalMin, this.normalMax);
  final String label;
  final String unit;
  final IconData icon;

  /// المعدل الطبيعي التقريبي (للضغط: الانقباضي). null = مفيش معدل ثابت.
  final double? normalMin;
  final double? normalMax;

  bool get hasNormalRange => normalMin != null && normalMax != null;
}

enum VitalStatus { normal, high, low, none }

class VitalReading extends Equatable {
  final String id;
  final VitalType type;

  /// القيمة اللي بتتعرض، زي "119/78".
  final String display;

  /// القيمة اللي بتترسم (للضغط: الانقباضي).
  final double value;
  final String dayLabel;
  final String timeLabel;

  const VitalReading({
    required this.id,
    required this.type,
    required this.display,
    required this.value,
    required this.dayLabel,
    required this.timeLabel,
  });

  VitalStatus get status {
    if (!type.hasNormalRange) return VitalStatus.none;
    if (value > type.normalMax!) return VitalStatus.high;
    if (value < type.normalMin!) return VitalStatus.low;
    return VitalStatus.normal;
  }

  @override
  List<Object?> get props => [id, type, display, value, dayLabel, timeLabel];
}
