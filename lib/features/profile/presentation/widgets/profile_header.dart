import 'package:flutter/material.dart';

import '../../../../app/shell/widgets/app_header_actions.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('حسابي', style: Theme.of(context).textTheme.headlineMedium),
        const Spacer(),
        const AppHeaderActions(),
      ],
    );
  }
}
