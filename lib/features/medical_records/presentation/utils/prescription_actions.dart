import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/utils/ui_message.dart';

void toggleMedicineReminder(BuildContext context, {required bool enabled}) {
  // TODO: اربطها بالإشعارات المحلية لما تتعمل.
  showAppMessage(
    context,
    enabled ? 'هنفكّرك بمواعيد الأدوية' : 'تم إيقاف التذكير',
  );
}

void orderPrescription(BuildContext context) => context.go(AppRoutes.pharmacy);
