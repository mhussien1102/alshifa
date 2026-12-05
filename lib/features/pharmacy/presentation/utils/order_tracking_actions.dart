import 'package:flutter/widgets.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/utils/ui_message.dart';

Future<void> callCourier(BuildContext context, String phone) async {
  final launched = await launchUrl(Uri(scheme: 'tel', path: phone));
  if (!launched && context.mounted) {
    showAppMessage(context, 'تعذّر فتح الاتصال');
  }
}
