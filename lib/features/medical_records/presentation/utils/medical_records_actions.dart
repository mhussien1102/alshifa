import 'package:flutter/widgets.dart';

import '../../../../core/utils/ui_message.dart';
import '../../domain/entities/medical_record.dart';

void downloadRecord(BuildContext context, MedicalRecord record) {
  // TODO: اربطها بالـ API لما يكون رابط الملف متاح.
  showAppMessage(context, 'جارٍ تحميل ${record.title}…');
}
