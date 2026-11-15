import 'package:flutter/material.dart';

import '../../../../core/utils/formaters.dart';
import '../../../../core/utils/navigation_actions.dart';
import '../../../../core/utils/ui_message.dart';
import '../../../../core/widgets/success_dialog.dart';
import '../../domain/entities/doctor.dart';
import '../cubit/booking_state.dart';

Future<void> confirmBooking(
    BuildContext context,
    Doctor doctor,
    BookingState state,
    ) async {
  final slot = state.selectedSlot;
  if (slot == null) {
    showAppMessage(context, 'اختر وقتًا للموعد');
    return;
  }

  await showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => SuccessDialog(
      title: 'تم تأكيد الحجز',
      message:
      'تم حجز موعدك مع ${doctor.name} يوم ${Formatters.appointmentSummary(state.selectedDay, slot.label).replaceFirst(' · ', ' الساعة ')}.',
      buttonText: 'العودة إلى الأطباء',
    ),
  );
  if (context.mounted) goBack(context);
}