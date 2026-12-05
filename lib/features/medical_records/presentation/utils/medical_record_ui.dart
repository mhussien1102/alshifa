import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../domain/entities/medical_record.dart';

extension RecordCategoryUi on RecordCategory {
  String get label => switch (this) {
        RecordCategory.labs => 'التحاليل',
        RecordCategory.radiology => 'الأشعة',
        RecordCategory.prescriptions => 'الوصفات',
      };

  IconData get icon => switch (this) {
        RecordCategory.labs => LucideIcons.flaskConical,
        RecordCategory.radiology => LucideIcons.scanLine,
        RecordCategory.prescriptions => LucideIcons.fileText,
      };

  String get emptyMessage => switch (this) {
        RecordCategory.labs => 'لا توجد تحاليل حتى الآن',
        RecordCategory.radiology => 'لا توجد أشعة حتى الآن',
        RecordCategory.prescriptions => 'لا توجد وصفات حتى الآن',
      };
}

extension MedicalRecordUi on MedicalRecord {
  String get statusLabel {
    if (isReady) return 'جاهزة';
    return category == RecordCategory.labs ? 'قيد التحليل' : 'قيد المراجعة';
  }
}
