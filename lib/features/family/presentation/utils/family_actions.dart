import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/ui_message.dart';
import '../cubit/family_cubit.dart';
import '../widgets/add_member_sheet.dart';

Future<void> openAddMember(BuildContext context) async {
  final cubit = context.read<FamilyCubit>();
  final result = await showModalBottomSheet<NewFamilyMember>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const AddMemberSheet(),
  );
  if (result == null || !context.mounted) return;
  cubit.add(name: result.name, relation: result.relation);
  showAppMessage(context, 'اتضاف ${result.name}');
}
