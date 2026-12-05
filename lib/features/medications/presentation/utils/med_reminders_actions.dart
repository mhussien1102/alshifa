import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/ui_message.dart';
import '../cubit/med_reminders_cubit.dart';
import '../widgets/add_reminder_sheet.dart';

Future<void> openAddReminder(BuildContext context) async {
  final cubit = context.read<MedRemindersCubit>();
  final result = await showModalBottomSheet<NewReminder>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const AddReminderSheet(),
  );
  if (result == null || !context.mounted) return;
  cubit.add(name: result.name, time: result.time, note: result.note);
  showAppMessage(context, 'اتضاف التذكير');
}
