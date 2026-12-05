import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/utils/navigation_actions.dart';
import '../../../../core/utils/ui_message.dart';
import '../../../doctors/domain/entities/doctor.dart';

void openRateDoctor(BuildContext context, Doctor doctor) =>
    context.push(AppRoutes.rateDoctor, extra: doctor);

void bookFollowUp(BuildContext context, Doctor doctor) =>
    context.push(AppRoutes.bookAppointment, extra: doctor);

// TODO: نزّل ملخص الزيارة PDF من الـ API وافتحه بـ open_filex.
void downloadVisitPdf(BuildContext context) =>
    showAppMessage(context, 'تحميل الملخص هيتاح لما يترفع من المستشفى');

void submitRating(BuildContext context, int stars) {
  // TODO: ابعت التقييم للـ API.
  showAppMessage(context, 'شكرًا على تقييمك');
  goBack(context);
}
