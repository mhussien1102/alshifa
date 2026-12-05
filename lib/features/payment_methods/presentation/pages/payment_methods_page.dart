import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/payment_methods_cubit.dart';
import '../widgets/payment_methods_view.dart';

class PaymentMethodsPage extends StatelessWidget {
  const PaymentMethodsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PaymentMethodsCubit(),
      child: const Scaffold(
        body: SafeArea(bottom: false, child: PaymentMethodsView()),
      ),
    );
  }
}
