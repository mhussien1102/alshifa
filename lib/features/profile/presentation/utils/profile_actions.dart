import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/utils/navigation_actions.dart';
import '../../../../core/utils/ui_message.dart';
import '../../../auth/presentation/cubit/user_cubit.dart';

void openPersonalInfo(BuildContext context) =>
    context.push(AppRoutes.personalInfo);

void openAppointments(BuildContext context) =>
    context.push(AppRoutes.appointments);

void openMyOrders(BuildContext context) => context.push(AppRoutes.myOrders);

void openInsurance(BuildContext context) => context.push(AppRoutes.insurance);

void openEmergencyContacts(BuildContext context) =>
    context.push(AppRoutes.emergencyContacts);

void openRoute(BuildContext context, String route) => context.push(route);

void savePersonalInfo(
  BuildContext context,
  GlobalKey<FormState> formKey, {
  required String name,
}) {
  if (!(formKey.currentState?.validate() ?? false)) return;
  // TODO: ابعت باقي البيانات للـ API لما يكون جاهز.
  context.read<UserCubit>().updateName(name);
  showAppMessage(context, 'تم حفظ التعديلات');
  goBack(context);
}
