import 'package:flutter/material.dart';

import '../widgets/insurance_update_form.dart';

class InsuranceUpdatePage extends StatelessWidget {
  const InsuranceUpdatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(bottom: false, child: InsuranceUpdateForm()),
    );
  }
}
