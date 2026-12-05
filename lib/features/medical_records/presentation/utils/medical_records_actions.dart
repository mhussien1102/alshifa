import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/utils/ui_message.dart';
import '../../domain/entities/medical_record.dart';

void downloadRecord(BuildContext context, MedicalRecord record) {
  // TODO: اربطها بالـ API لما يكون رابط الملف متاح.
  showAppMessage(context, 'جارٍ تحميل ${record.title}…');
}

bool canOpenRecordDetails(MedicalRecord record) => record.isReady;

void openRecordDetails(BuildContext context, MedicalRecord record) {
  final route = switch (record.category) {
    RecordCategory.labs => AppRoutes.labResult,
    RecordCategory.radiology => AppRoutes.radiologyDetails,
    RecordCategory.prescriptions => AppRoutes.prescriptionDetails,
  };
  context.push(route, extra: record);
}
