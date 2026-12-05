import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/invoices_cubit.dart';
import '../widgets/invoices_view.dart';

class InvoicesPage extends StatelessWidget {
  const InvoicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => InvoicesCubit(),
      child: const Scaffold(body: SafeArea(bottom: false, child: InvoicesView())),
    );
  }
}
