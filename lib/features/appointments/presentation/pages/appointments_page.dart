import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/appointments_cubit.dart';
import '../widgets/appointments_view.dart';

class AppointmentsPage extends StatelessWidget {
  const AppointmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AppointmentsCubit(),
      child: const Scaffold(body: SafeArea(bottom: false, child: AppointmentsView())),
    );
  }
}
