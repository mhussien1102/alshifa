import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/emergency_contacts_cubit.dart';
import '../widgets/emergency_contacts_view.dart';

class EmergencyContactsPage extends StatelessWidget {
  const EmergencyContactsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => EmergencyContactsCubit(),
      child: const Scaffold(
        body: SafeArea(bottom: false, child: EmergencyContactsView()),
      ),
    );
  }
}
