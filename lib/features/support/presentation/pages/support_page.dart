import 'package:flutter/material.dart';

import '../widgets/support_view.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(bottom: false, child: SupportView()),
    );
  }
}
