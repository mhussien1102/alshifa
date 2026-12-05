import 'package:flutter/material.dart';

import '../widgets/insurance_view.dart';

class InsurancePage extends StatelessWidget {
  const InsurancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(bottom: false, child: InsuranceView()),
    );
  }
}
