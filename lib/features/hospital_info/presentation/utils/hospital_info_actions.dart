import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/utils/ui_message.dart';

// TODO: حط إحداثيات المستشفى الحقيقية وافتح الخرائط بـ url_launcher.
void openHospitalDirections(BuildContext context) =>
    showAppMessage(context, 'هنضيف موقع المستشفى على الخريطة قريب');

void openDepartment(BuildContext context) => context.go(AppRoutes.doctors);
