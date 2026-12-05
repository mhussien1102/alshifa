import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/utils/ui_message.dart';
import '../../data/datasources/home_sample_data.dart';

String greetingFor(DateTime now) {
  return now.hour < 12 ? 'صباح الخير' : 'مساء الخير';
}

Future<void> callEmergency(BuildContext context) async {
  final launched = await launchUrl(
    Uri(scheme: 'tel', path: emergencyPhoneNumber),
  );
  if (!launched && context.mounted) {
    showAppMessage(context, 'تعذّر فتح الاتصال، اتصل بـ $emergencyPhoneNumber');
  }
}

void openDoctorsTab(BuildContext context) => context.go(AppRoutes.doctors);

void openRecordsTab(BuildContext context) => context.go(AppRoutes.records);

void openPharmacyTab(BuildContext context) => context.go(AppRoutes.pharmacy);

void openVideoConsultation(BuildContext context) {
  context.push(AppRoutes.videoCall, extra: sampleUpcomingAppointment.doctor);
}

void openAppointments(BuildContext context) =>
    context.push(AppRoutes.appointments);
