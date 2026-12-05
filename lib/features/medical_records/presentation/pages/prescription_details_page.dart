import 'package:flutter/material.dart';

import '../../data/datasources/prescriptions_sample_data.dart';
import '../../domain/entities/medical_record.dart';
import '../widgets/prescription_details_view.dart';

class PrescriptionDetailsPage extends StatelessWidget {
  final MedicalRecord record;

  const PrescriptionDetailsPage({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: PrescriptionDetailsView(
          record: record,
          prescription: prescriptionFor(record.id),
        ),
      ),
    );
  }
}
