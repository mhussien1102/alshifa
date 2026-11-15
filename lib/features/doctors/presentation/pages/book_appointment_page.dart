import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/doctor.dart';
import '../cubit/booking_cubit.dart';
import '../widgets/booking_view.dart';

class BookAppointmentPage extends StatelessWidget {
  final Doctor doctor;

  const BookAppointmentPage({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BookingCubit(),
      child: Scaffold(
        body: SafeArea(bottom: false, child: BookingView(doctor: doctor)),
      ),
    );
  }
}