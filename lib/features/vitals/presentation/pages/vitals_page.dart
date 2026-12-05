import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/vitals_cubit.dart';
import '../widgets/vitals_view.dart';

class VitalsPage extends StatelessWidget {
  const VitalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => VitalsCubit(),
      child: const Scaffold(body: SafeArea(bottom: false, child: VitalsView())),
    );
  }
}
