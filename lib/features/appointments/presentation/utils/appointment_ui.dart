import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../doctors/domain/entities/visit_type.dart';
import '../../domain/entities/appointment.dart';
import '../cubit/appointments_state.dart';

extension AppointmentsTabUi on AppointmentsTab {
  String get label => switch (this) {
        AppointmentsTab.upcoming => 'القادمة',
        AppointmentsTab.past => 'السابقة',
      };

  String get emptyMessage => switch (this) {
        AppointmentsTab.upcoming => 'مفيش مواعيد قادمة',
        AppointmentsTab.past => 'مفيش مواعيد سابقة',
      };
}

extension AppointmentStatusUi on AppointmentStatus {
  String get label => switch (this) {
        AppointmentStatus.confirmed => 'مؤكد',
        AppointmentStatus.pending => 'بانتظار التأكيد',
        AppointmentStatus.completed => 'تم',
        AppointmentStatus.cancelled => 'ملغي',
      };

  Color get background => switch (this) {
        AppointmentStatus.confirmed => AppColors.primaryTint,
        AppointmentStatus.pending => AppColors.warningBg,
        AppointmentStatus.completed => AppColors.disabledFill,
        AppointmentStatus.cancelled => AppColors.error.withValues(alpha: 0.1),
      };

  Color get color => switch (this) {
        AppointmentStatus.confirmed => AppColors.primary,
        AppointmentStatus.pending => AppColors.warningText,
        AppointmentStatus.completed => AppColors.textSecondary,
        AppointmentStatus.cancelled => AppColors.error,
      };
}

extension VisitTypeUi on VisitType {
  String get label => switch (this) {
        VisitType.inHospital => 'كشف في العيادة · المبنى الرئيسي',
        VisitType.video => 'استشارة فيديو',
      };

  IconData get icon => switch (this) {
        VisitType.inHospital => LucideIcons.mapPin,
        VisitType.video => LucideIcons.video,
      };
}
