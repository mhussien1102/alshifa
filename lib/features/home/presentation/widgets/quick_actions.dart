import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../utils/home_actions.dart';
import 'quick_action_item.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: QuickActionItem(
            icon: LucideIcons.calendar,
            label: 'حجز موعد',
            onTap: () => openDoctorsTab(context),
          ),
        ),
        Expanded(
          child: QuickActionItem(
            icon: LucideIcons.video,
            label: 'استشارة فيديو',
            onTap: () => openVideoConsultation(context),
          ),
        ),
        Expanded(
          child: QuickActionItem(
            icon: LucideIcons.flaskConical,
            label: 'التحاليل',
            onTap: () => openRecordsTab(context),
          ),
        ),
        Expanded(
          child: QuickActionItem(
            icon: LucideIcons.pill,
            label: 'الأدوية',
            onTap: () => openPharmacyTab(context),
          ),
        ),
      ],
    );
  }
}
