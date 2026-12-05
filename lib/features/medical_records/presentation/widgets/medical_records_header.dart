import 'package:flutter/material.dart';

import '../../../../app/shell/widgets/app_header_actions.dart';

class MedicalRecordsHeader extends StatelessWidget {
  const MedicalRecordsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('السجل الطبي', style: Theme.of(context).textTheme.headlineMedium),
        const Spacer(),
        const AppHeaderActions(),
      ],
    );
  }
}
