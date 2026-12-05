import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../onboarding/data/datasources/onboarding_storage.dart';

Future<void> continueFromSplash(BuildContext context) async {
  final router = GoRouter.of(context);
  final seen = await OnboardingStorage.hasSeen();
  router.go(seen ? AppRoutes.login : AppRoutes.onboarding);
}
