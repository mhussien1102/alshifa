import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/ui_message.dart';
import '../cubit/vitals_cubit.dart';
import '../widgets/add_reading_sheet.dart';

Future<void> openAddReading(BuildContext context) async {
  final cubit = context.read<VitalsCubit>();
  final result = await showModalBottomSheet<NewReading>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => AddReadingSheet(type: cubit.state.selected),
  );
  if (result == null || !context.mounted) return;
  cubit.add(display: result.display, value: result.value);
  showAppMessage(context, 'اتسجلت القراءة');
}
