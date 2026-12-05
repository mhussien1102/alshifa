import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/utils/navigation_actions.dart';

String formatCallDuration(Duration duration) {
  final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
  final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
  final hours = duration.inHours;
  final text = hours > 0 ? '$hours:$minutes:$seconds' : '$minutes:$seconds';
  return Formatters.digits(text);
}

void endCall(BuildContext context) => goBack(context);

void openCallChat(BuildContext context) => context.push(AppRoutes.liveChat);
