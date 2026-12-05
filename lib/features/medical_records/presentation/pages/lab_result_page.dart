import 'package:flutter/material.dart';

import '../../data/datasources/lab_reports_sample_data.dart';
import '../../domain/entities/medical_record.dart';
import '../widgets/lab_result_view.dart';

class LabResultPage extends StatelessWidget {
  final MedicalRecord record;

  const LabResultPage({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: LabResultView(record: record, report: labReportFor(record.id)),
      ),
    );
  }
}
