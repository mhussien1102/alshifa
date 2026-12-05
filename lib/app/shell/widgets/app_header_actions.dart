import 'package:flutter/material.dart';

import '../../../core/constants/app_size.dart';
import 'app_menu_button.dart';
import 'app_notifications_button.dart';

class AppHeaderActions extends StatelessWidget {
  const AppHeaderActions({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppNotificationsButton(),
        SizedBox(width: AppSizes.sm),
        AppMenuButton(),
      ],
    );
  }
}