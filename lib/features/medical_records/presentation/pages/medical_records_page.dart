import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/medical_records_cubit.dart';
import '../widgets/medical_records_view.dart';

class MedicalRecordsPage extends StatelessWidget {
  const MedicalRecordsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MedicalRecordsCubit(),
      child: const Scaffold(
        body: SafeArea(bottom: false, child: MedicalRecordsView()),
      ),
    );
  }
}
