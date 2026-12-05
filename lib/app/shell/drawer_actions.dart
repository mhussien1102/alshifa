import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/pharmacy/presentation/cubit/cart_cubit.dart';
import '../router/app_routes.dart';
import 'shell_actions.dart';

/// مدة قفل الـ Drawer في Flutter (~246ms).
/// بنستناها قبل ما نفتح صفحة جديدة، عشان لو الصفحة غطّت الـ Drawer وهو لسه
/// بيتقفل، الأنيميشن بيقف في النص ويكمّل لما ترجع، فتشوف الـ Drawer تاني لحظة.
const _drawerCloseDuration = Duration(milliseconds: 250);

void selectDrawerTab(StatefulNavigationShell shell, int index) {
  closeDrawer();
  switchTab(shell, index);
}

Future<void> openDrawerRoute(BuildContext context, String route) async {
  final router = GoRouter.of(context);
  closeDrawer();
  await Future<void>.delayed(_drawerCloseDuration);
  router.push(route);
}

Future<void> openDrawerCart(BuildContext context) async {
  if (context.read<CartCubit>().state.isEmpty) {
    closeDrawer();
    return;
  }
  await openDrawerRoute(context, AppRoutes.cart);
}

void logout(BuildContext context) {
  context.read<CartCubit>().clear();
  context.go(AppRoutes.login);
}
