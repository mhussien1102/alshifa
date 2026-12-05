import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/addresses_cubit.dart';
import '../widgets/addresses_view.dart';

class AddressesPage extends StatelessWidget {
  const AddressesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AddressesCubit(),
      child: const Scaffold(body: SafeArea(bottom: false, child: AddressesView())),
    );
  }
}
