import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../router/app_routes.dart';
import 'shell_keys.dart';

void switchTab(StatefulNavigationShell shell, int index) {
  shell.goBranch(index, initialLocation: index == shell.currentIndex);
}

void openDrawer() {
  mainScaffoldKey.currentState?.openEndDrawer();
}

void closeDrawer() {
  mainScaffoldKey.currentState?.closeEndDrawer();
}

void openNotifications(BuildContext context) {
  context.push(AppRoutes.notifications);
}