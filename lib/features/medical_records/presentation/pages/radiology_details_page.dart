import 'package:flutter/material.dart';

import '../../data/datasources/radiology_reports_sample_data.dart';
import '../../domain/entities/medical_record.dart';
import '../widgets/radiology_details_view.dart';

class RadiologyDetailsPage extends StatelessWidget {
  final MedicalRecord record;

  const RadiologyDetailsPage({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RadiologyDetailsView(
          record: record,
          report: radiologyReportFor(record.id),
        ),
      ),
    );
  }
}
