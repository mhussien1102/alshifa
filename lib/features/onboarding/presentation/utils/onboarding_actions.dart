import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../data/datasources/onboarding_storage.dart';

Future<void> finishOnboarding(
  BuildContext context, {
  bool toLogin = true,
}) async {
  final router = GoRouter.of(context);
  await OnboardingStorage.markSeen();
  if (toLogin) {
    router.go(AppRoutes.login);
  } else {
    router
      ..go(AppRoutes.login)
      ..push(AppRoutes.register);
  }
}
