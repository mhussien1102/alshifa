import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/med_reminders_cubit.dart';
import '../widgets/med_reminders_view.dart';

class MedRemindersPage extends StatelessWidget {
  const MedRemindersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MedRemindersCubit(),
      child: const Scaffold(
        body: SafeArea(bottom: false, child: MedRemindersView()),
      ),
    );
  }
}
