import 'package:flutter/material.dart';

import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/medical_record.dart';
import '../utils/medical_record_ui.dart';
import 'record_icon.dart';

class LabSummaryCard extends StatelessWidget {
  final MedicalRecord record;
  final String? doctorName;

  const LabSummaryCard({super.key, required this.record, this.doctorName});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final date = Formatters.date(record.date);

    return AppCard(
      child: Row(
        children: [
          RecordIcon(category: record.category, ready: record.isReady),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  record.title,
                  style: textTheme.titleMedium?.copyWith(fontSize: 18),
                ),
                Text(
                  doctorName == null ? date : '$date · $doctorName',
                  style: textTheme.bodyMedium?.copyWith(fontSize: 14),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSizes.sm),
          StatusBadge(text: record.statusLabel),
        ],
      ),
    );
  }
}
