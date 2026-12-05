import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/formaters.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/medical_record.dart';
import '../utils/medical_record_ui.dart';
import 'record_download_button.dart';
import 'record_icon.dart';

class MedicalRecordCard extends StatelessWidget {
  final MedicalRecord record;
  final VoidCallback onDownload;

  const MedicalRecordCard({
    super.key,
    required this.record,
    required this.onDownload,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final date = Formatters.date(record.date);
    final meta =
        record.doctorName == null ? date : '$date · ${record.doctorName}';

    return Container(
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusCard),
        border: Border.all(color: AppColors.border),
      ),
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
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(fontSize: 17),
                ),
                const SizedBox(height: AppSizes.xs / 2),
                Text(
                  meta,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium?.copyWith(fontSize: 14),
                ),
                const SizedBox(height: AppSizes.sm - 2),
                record.isReady
                    ? StatusBadge(text: record.statusLabel)
                    : StatusBadge(
                        text: record.statusLabel,
                        background: AppColors.warningBg,
                        color: AppColors.warningText,
                      ),
              ],
            ),
          ),
          if (record.isReady) ...[
            const SizedBox(width: AppSizes.md),
            RecordDownloadButton(onPressed: onDownload),
          ],
        ],
      ),
    );
  }
}
