import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/vital_reading.dart';

extension VitalStatusUi on VitalStatus {
  String get label => switch (this) {
        VitalStatus.normal => 'طبيعي',
        VitalStatus.high => 'مرتفع',
        VitalStatus.low => 'منخفض',
        VitalStatus.none => 'مسجّل',
      };

  Color get background => switch (this) {
        VitalStatus.normal => const Color(0xFFE3F3EA),
        VitalStatus.high || VitalStatus.low => AppColors.warningBg,
        VitalStatus.none => AppColors.primaryTint,
      };

  Color get color => switch (this) {
        VitalStatus.normal => const Color(0xFF1E6B42),
        VitalStatus.high || VitalStatus.low => AppColors.warningText,
        VitalStatus.none => AppColors.primary,
      };
}
