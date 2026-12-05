import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/utils/ui_message.dart';
import '../../data/datasources/support_sample_data.dart';

void openLiveChat(BuildContext context) => context.push(AppRoutes.liveChat);

Future<void> callSupport(BuildContext context) async {
  final launched = await launchUrl(Uri(scheme: 'tel', path: supportPhoneNumber));
  if (!launched && context.mounted) {
    showAppMessage(context, 'تعذّر فتح الاتصال');
  }
}
