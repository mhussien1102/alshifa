import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/family_cubit.dart';
import '../widgets/family_members_view.dart';

class FamilyMembersPage extends StatelessWidget {
  const FamilyMembersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FamilyCubit(),
      child: const Scaffold(
        body: SafeArea(bottom: false, child: FamilyMembersView()),
      ),
    );
  }
}
