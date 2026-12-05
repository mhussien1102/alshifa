import 'package:flutter/material.dart';

import '../../../../core/utils/ui_message.dart';
import '../../../doctors/domain/entities/doctor.dart';
import '../../domain/entities/medical_record.dart';
import '../widgets/share_with_doctor_sheet.dart';

Future<void> shareRecordWithDoctor(
  BuildContext context,
  MedicalRecord record,
) async {
  final doctor = await showModalBottomSheet<Doctor>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => ShareWithDoctorSheet(record: record),
  );
  if (doctor == null || !context.mounted) return;
  // TODO: ابعت الملف للطبيب عن طريق الـ API.
  showAppMessage(context, 'تمت مشاركة ${record.title} مع ${doctor.name}');
}
