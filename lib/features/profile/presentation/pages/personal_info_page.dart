import 'package:flutter/material.dart';

import '../widgets/personal_info_form.dart';

class PersonalInfoPage extends StatelessWidget {
  const PersonalInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(bottom: false, child: PersonalInfoForm()),
    );
  }
}
