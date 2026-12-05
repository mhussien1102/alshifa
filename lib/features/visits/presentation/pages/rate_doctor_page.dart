import 'package:flutter/material.dart';

import '../../../doctors/domain/entities/doctor.dart';
import '../widgets/rate_doctor_view.dart';

class RateDoctorPage extends StatelessWidget {
  final Doctor doctor;

  const RateDoctorPage({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(bottom: false, child: RateDoctorView(doctor: doctor)),
    );
  }
}
