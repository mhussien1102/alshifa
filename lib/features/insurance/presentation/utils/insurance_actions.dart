import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/navigation_actions.dart';
import '../../../../core/utils/ui_message.dart';
import '../../../auth/domain/entities/user_summary.dart';
import '../../domain/entities/insurance_policy.dart';
import '../widgets/insurance_card.dart';

void updateInsurance(BuildContext context) {
  context.push(AppRoutes.insuranceUpdate);
}

Future<void> showInsuranceCard(
  BuildContext context,
  InsurancePolicy policy,
  UserSummary user,
) {
  return showDialog<void>(
    context: context,
    builder: (_) => Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.all(AppSizes.lg),
      child: InsuranceCard(policy: policy, holderName: user.name, large: true),
    ),
  );
}

Future<DateTime?> pickInsuranceExpiry(BuildContext context, DateTime initial) {
  final now = DateTime.now();
  return showDatePicker(
    context: context,
    initialDate: initial.isBefore(now) ? now : initial,
    firstDate: now,
    lastDate: DateTime(now.year + 10),
    helpText: 'تاريخ انتهاء التأمين',
  );
}

void submitInsuranceUpdate(
  BuildContext context,
  GlobalKey<FormState> formKey, {
  required bool photosReady,
}) {
  if (!(formKey.currentState?.validate() ?? false)) return;
  if (!photosReady) {
    showAppMessage(context, 'ارفع صورة وش وضهر الكارت');
    return;
  }
  // TODO: ابعت البيانات والصور للـ API.
  showAppMessage(context, 'تم إرسال البيانات للمراجعة');
  goBack(context);
}
