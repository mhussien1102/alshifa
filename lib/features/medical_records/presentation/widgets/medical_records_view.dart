import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_size.dart';
import '../cubit/medical_records_cubit.dart';
import '../cubit/medical_records_state.dart';
import '../utils/medical_record_ui.dart';
import '../utils/medical_records_actions.dart';
import 'medical_record_card.dart';
import 'medical_records_empty_state.dart';
import 'medical_records_header.dart';
import 'record_category_tabs.dart';

class MedicalRecordsView extends StatelessWidget {
  const MedicalRecordsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MedicalRecordsCubit, MedicalRecordsState>(
      builder: (context, state) {
        final records = state.visibleRecords;

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.screenPadding,
              ),
              child: Column(
                children: [
                  const SizedBox(height: AppSizes.xxl),
                  const MedicalRecordsHeader(),
                  const SizedBox(height: AppSizes.lg),
                  RecordCategoryTabs(
                    selected: state.category,
                    onSelected:
                        context.read<MedicalRecordsCubit>().selectCategory,
                  ),
                  const SizedBox(height: AppSizes.lg),
                ],
              ),
            ),
            Expanded(
              child: records.isEmpty
                  ? MedicalRecordsEmptyState(
                      message: state.category.emptyMessage,
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(
                        AppSizes.screenPadding,
                        0,
                        AppSizes.screenPadding,
                        AppSizes.lg,
                      ),
                      itemCount: records.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: AppSizes.md),
                      itemBuilder: (context, index) {
                        final record = records[index];
                        return MedicalRecordCard(
                          key: ValueKey(record.id),
                          record: record,
                          onDownload: () => downloadRecord(context, record),
                          onTap: canOpenRecordDetails(record)
                              ? () => openRecordDetails(context, record)
                              : null,
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}
