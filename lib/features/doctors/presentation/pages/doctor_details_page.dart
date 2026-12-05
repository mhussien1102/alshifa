import 'package:flutter/material.dart';

import '../../data/datasources/doctor_profiles_sample_data.dart';
import '../../domain/entities/doctor.dart';
import '../widgets/doctor_details_view.dart';

class DoctorDetailsPage extends StatelessWidget {
  final Doctor doctor;

  const DoctorDetailsPage({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DoctorDetailsView(doctor: doctor, profile: profileFor(doctor.id)),
    );
  }
}
