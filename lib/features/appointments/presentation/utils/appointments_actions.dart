import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/utils/ui_message.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../domain/entities/appointment.dart';
import '../cubit/appointments_cubit.dart';

Future<void> cancelAppointment(
  BuildContext context,
  Appointment appointment,
) async {
  final confirmed = await showConfirmDialog(
    context,
    title: 'إلغاء الموعد؟',
    message: 'هيتلغي موعدك مع ${appointment.doctor.name}.',
    confirmText: 'إلغاء الموعد',
    destructive: true,
  );
  if (!confirmed || !context.mounted) return;
  context.read<AppointmentsCubit>().cancel(appointment.id);
  showAppMessage(context, 'تم إلغاء الموعد');
}

void rescheduleAppointment(BuildContext context, Appointment appointment) {
  context.push(AppRoutes.bookAppointment, extra: appointment.doctor);
}

void openVisitSummary(BuildContext context, Appointment appointment) {
  context.push(AppRoutes.visitSummary, extra: appointment);
}

void bookNewAppointment(BuildContext context) {
  context.go(AppRoutes.doctors);
}
